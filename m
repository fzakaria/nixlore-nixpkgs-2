From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensnitch: 1.5.0 -> 1.5.1
Date: Wed, 20 Apr 2022 10:59:35 +0000
Message-ID: <169330.rc854003797@nixpkgs.nixlore.dev>
In-Reply-To: <169330.rc853996474@nixpkgs.nixlore.dev>
References: <169330@nixpkgs.nixlore.dev> <169330.rc853996474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169330#discussion_r854003797
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/opensnitch/daemon.nix b/pkgs/tools/networking/opensnitch/daemon.nix
> @@ -15,13 +15,13 @@
> [...]
> +  version = "1.5.1";
>  
>    src = fetchFromGitHub {
>      owner = "evilsocket";
>      repo = "opensnitch";
> -    rev = "v${version}";
> -    sha256 = "sha256-vtD82v0VlaJtCICXduD3IxJ0xjlBuzGKLWLoCiwPX2I=";
> +    rev = "refs/tags/v${version}";

I saw it the other day in a package when there was a tag + branch with the same name but IDK if it's worth doing all the time.
At that point we could put a tag attribute on `fetchFromGitHub` and have it fill that `refs/tags/` part in for us
