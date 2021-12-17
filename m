From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Consistent PATH between ctx.actions.run and ctx.actions.run_shell
Date: Fri, 17 Dec 2021 03:58:21 +0000
Message-ID: <146389.rc771089121@nixpkgs.nixlore.dev>
In-Reply-To: <146389.patch.cd842a9e42c3@nixpkgs.nixlore.dev>
References: <146389@nixpkgs.nixlore.dev> <146389.patch.cd842a9e42c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146389#discussion_r771089121
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel_4/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_4/default.nix
> @@ -667,7 +664,7 @@ stdenv.mkDerivation rec {
>    # Save paths to hardcoded dependencies so Nix can detect them.
>    postFixup = ''
>      mkdir -p $out/nix-support
> -    echo "${customBash} ${defaultShellPath}" >> $out/nix-support/depends
> +    echo "${defaultShellPath}" >> $out/nix-support/depends
>      # The templates get tar’d up into a .jar,

Specifying `python27` and `python3` isn't necessary anymore since they're part of `defaultShellPath`.
