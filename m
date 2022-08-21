From: "JasonWoof" <JasonWoof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apache module can't do ip-based VirtualHosts
Date: Sun, 21 Aug 2022 16:51:07 +0000
Message-ID: <187645.c1221582025@nixpkgs.nixlore.dev>
In-Reply-To: <187645@nixpkgs.nixlore.dev>
References: <187645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187645#issuecomment-1221582025
X-GitHub-Login: JasonWoof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I figured out why this works in some configurations, but not mine. Some I think it has to do with how the ip addresses land on devices, or maybe just catchall addresses conflict with more specific ones.

If I have one VirtualHost listening on 127.0.0.1 and one listening on a static IP on a different network device, then it works fine, but one on ``127.0.0.1`` and one on ``*`` fails (see below.)

The host I'm configuring gets one of it's IP addresses from DHCP, so it'd be useful to be able to have a VirtualHost on ``*``.

Here's a minimal version of what I'm trying to do that exhibits the bug:

```
    services.httpd.virtualHosts = {
        "1_localhost" = {
            hostName = "localhost";
            documentRoot = "/var/www/private";
            listen = [{ip = "127.0.0.1"; port = 80; ssl = false;}];
            addSSL = false;
        };
        "2_public" = {
            hostName = "public";
            documentRoot = "/var/www/public";
            # adding the following line will avoid this bug:
            # listen = [{ip = "200:1234:1234:1234:1234:1234:1234:1234"; port = 80; ssl = false;}];
            addSSL = false;
        };
    };
```

this creates the following in /etc/httpd/httpd.conf

```
Listen 127.0.0.1:80 http
Listen *:80 http
```

and apache fails to start with this error message:

```
Aug 21 12:19:10 gold httpd[9950]: (98)Address already in use: AH00072: make_sock: could not bind to address [::]:80
Aug 21 12:19:10 gold httpd[9950]: (98)Address already in use: AH00072: make_sock: could not bind to address 0.0.0.0:80
```

I don't know what makes certain IPs conflict, but it seems like ``*`` and ``0.0.0.0`` both conflict with ``127.0.0.1``.

If it has nothing to do with which card the ip addresses are hosted on, and just that the catchall addresses conflict with specific ones, then this could be fixed by making the dedup code that generates the ``Listen`` directives smarter. i.e. making it delete any ipv4 addresses if there's ``0.0.0.0`` or ``*``, and delete any ipv6 addresses if there's a ``[::]`` or ``*``.

Or, if it's not as simple as that, then the apache nix module could go back to allowing configuration.nix to supply the ``Listen`` directives directly.
