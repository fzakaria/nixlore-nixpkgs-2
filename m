From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agda: install literate files
Date: Sun, 31 May 2020 11:33:25 +0000
Message-ID: <89245.rc432937612@nixpkgs.nixlore.dev>
In-Reply-To: <89245.patch.e215c3bcac09@nixpkgs.nixlore.dev>
References: <89245@nixpkgs.nixlore.dev> <89245.patch.e215c3bcac09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89245#discussion_r432937612
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/agda/default.nix b/pkgs/build-support/agda/default.nix
> @@ -59,7 +59,12 @@ let
>          installPhase = if installPhase != null then installPhase else ''
>            runHook preInstall
>            mkdir -p $out
> -          find \( -name '*.agda' -or -name '*.agdai' -or -name '*.agda-lib' \) -exec cp -p --parents -t "$out" {} +
> +          find \( -name '*.agda' \

You could put the patterns in a list of strings and use `builtins.map` and `builtins.concatStringsSep` to create this command.
