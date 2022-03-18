From: "greizgh" <greizgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seahub - add ipv6 support
Date: Fri, 18 Mar 2022 21:07:20 +0000
Message-ID: <164713.c1072796086@nixpkgs.nixlore.dev>
In-Reply-To: <164713@nixpkgs.nixlore.dev>
References: <164713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164713#issuecomment-1072796086
X-GitHub-Login: greizgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I only tested with the upsteam repo not with the fork. I added this to my config, should do the same as the PR:
> 
> ```
> systemd.services.seafile.serviceConfig.RestrictAddressFamilies = [ "AF_UNIX" "AF_INET" "AF_INET6" ];
> ```

This is surprising since there is no seafile service, only seahub & seaf-server. Besides, seahub and seafile-server should be behind a reverse proxy (example configuration can be seen in nixos test), so only the reverse proxy have to deal with ipv6.

I gave a quick try, and setting the host to ipv6 loopback did not raise any error, but the server is still listening on ipv4 (with a messed up address). I don't think that seafile-server itself supports ipv6.
