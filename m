From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: copy vendor instead of symlinking
Date: Wed, 28 Oct 2020 18:11:53 +0000
Message-ID: <101374.rc513661323@nixpkgs.nixlore.dev>
In-Reply-To: <101374.patch.effec85e9244@nixpkgs.nixlore.dev>
References: <101374@nixpkgs.nixlore.dev> <101374.patch.effec85e9244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101374#discussion_r513661323
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
> @@ -126,7 +126,7 @@ let
>      inherit (go) GOOS GOARCH;
>  
>      GO111MODULE = "on";
> -    GOFLAGS = "-mod=vendor";
> +    GOFLAGS = "-mod=vendor -trimpath";

Does this make `find $out/{bin,libexec,lib} -type f 2>/dev/null | xargs -r ${removeExpr removeReferences} || true` obsolete or what paths does it remove?
