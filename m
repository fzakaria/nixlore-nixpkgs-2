From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: copy vendor instead of symlinking
Date: Wed, 28 Oct 2020 23:56:47 +0000
Message-ID: <101374.rc513830352@nixpkgs.nixlore.dev>
In-Reply-To: <101374.rc513661323@nixpkgs.nixlore.dev>
References: <101374@nixpkgs.nixlore.dev> <101374.rc513661323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101374#discussion_r513830352
X-GitHub-Login: zowoq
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

Yes, we should be able to drop `removeReferences`.

I started working on this on a different branch and thought I'd combine them to save a few rebuilds but I seem to have messed them up. I'll need to fix it and retest.
