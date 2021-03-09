From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The matomo web-analytics service has a constrained url for archiving requests
Date: Tue, 09 Mar 2021 20:02:37 +0000
Message-ID: <110547.c794383652@nixpkgs.nixlore.dev>
In-Reply-To: <110547@nixpkgs.nixlore.dev>
References: <110547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110547#issuecomment-794383652
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This problem also affects me.

Also, I don't even understand how it makes sense to prefix a "user" component on the hostname.  If `networking.hostName` is "matomo" and `networking.domain` is "example.com" then the Matomo service computes a URL of `https://matomo.matomo.example.com` which is just wrong.

I'm not trying to use caddy. I just have a straightforward Matomo / nginx configuration - but it seems broken out of the box to me.

I'm currently working around this using this line in my configuration:

```
systemd.services.matomo-archive-processing.serviceConfig.ExecStart = pkgs.lib.mkForce "${config.services.matomo.package}/bin/matomo-console core:archive --url=https://mydomainname";
```
