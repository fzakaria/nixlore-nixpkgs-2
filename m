From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: add proxyCache options
Date: Tue, 29 Nov 2022 20:48:25 +0000
Message-ID: <198314.c1331284006@nixpkgs.nixlore.dev>
In-Reply-To: <198314@nixpkgs.nixlore.dev>
References: <198314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198314#issuecomment-1331284006
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Needed completely remove nginx directories from `/tmp`?
> 
> Yes.

Any possible variants?
These directories are already in use:
 - `/run/nginx` - located is PID file;
 - `/var/cache/nginx` - located cached files;
 - `/var/log/nginx` - located log files;
Directory locations in `proxy_temp_path` and `proxy_cache_path` must be different.

> > Needed create a directory `run/nginx` in `pkgs/build-support/docker/examples.nix`?
> 
> Yes.

In `pkgs/build-support/docker/examples.nix` there is no need to create directory `/run/nginx`, because location of PID file in configuration is set in `/dev/null` - `pid /dev/null;`
