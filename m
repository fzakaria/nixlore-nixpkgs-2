From: "acarrico" <acarrico@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Portunus doesn't just listen on localhost in NixOS
Date: Fri, 17 Mar 2023 15:53:15 +0000
Message-ID: <221678.c1474048227@nixpkgs.nixlore.dev>
In-Reply-To: <221678@nixpkgs.nixlore.dev>
References: <221678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221678#issuecomment-1474048227
X-GitHub-Login: acarrico
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the proposed new documentation for that change:

```
[nix-shell:/etc/nixos]# nixos-option services.portunus.port
Value:
8080

Default:
8080

Type:
"16 bit unsigned integer; between 0 and 65535 (both inclusive)"

Description:
{
  text = ''
    Port where the Portunus webserver should listen on.

    This must be put behind a TLS-capable reverse proxy because Portunus is only configured to listen on ::1, the I\
Pv6 loopback address.
  '';
}
```
