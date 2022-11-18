From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wlroots_0_16: init at 0.16
Date: Fri, 18 Nov 2022 12:18:43 +0000
Message-ID: <201453.rc1026369646@nixpkgs.nixlore.dev>
In-Reply-To: <201453.patch.c1ca692b06df@nixpkgs.nixlore.dev>
References: <201453@nixpkgs.nixlore.dev> <201453.patch.c1ca692b06df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201453#discussion_r1026369646
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wlroots/default.nix b/pkgs/development/libraries/wlroots/default.nix
> @@ -0,0 +1,135 @@
> [...]
> +, nixosTests
> +
> +, enableXWayland ? true
> +, xwayland ? null
> +}:
> +
> +let
> +  generic = { version, hash, extraBuildInputs ? [ ], extraNativeBuildInputs ? [ ], extraPatch ? "" }:

I feel like it'd be better to have the generic builder in a separate file rather than a function in a let binding.
