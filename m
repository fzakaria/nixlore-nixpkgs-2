From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: don't inherit build hooks when building go-modules
Date: Sun, 23 Apr 2023 21:03:01 +0000
Message-ID: <225349.rc1174651982@nixpkgs.nixlore.dev>
In-Reply-To: <225349.rc1164633481@nixpkgs.nixlore.dev>
References: <225349@nixpkgs.nixlore.dev> <225349.rc1164633481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225349#discussion_r1174651982
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
> @@ -83,12 +83,16 @@ let
> [...]
> +    # argue it's not ideal. Changing it may break vendor hashes in Nixpkgs and
> +    # out in the wild. In anycase, it's documented in:
> +    # doc/languages-frameworks/go.section.md
>      prePatch = args.prePatch or "";
>      patches = args.patches or [];
>      patchFlags = args.patchFlags or [];
>      postPatch = args.postPatch or "";
>      preBuild = args.preBuild or "";

Yeah, exactly. Forgot to change that when copying
