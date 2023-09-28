From: "DerGuteMoritz" <DerGuteMoritz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] babashka: use upstream version of Clojure tools
Date: Thu, 28 Sep 2023 10:01:40 +0000
Message-ID: <257473.rc1339861127@nixpkgs.nixlore.dev>
In-Reply-To: <257473.patch.9e2ee4c84610@nixpkgs.nixlore.dev>
References: <257473@nixpkgs.nixlore.dev> <257473.patch.9e2ee4c84610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257473#discussion_r1339861127
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/babashka/default.nix b/pkgs/development/interpreters/babashka/default.nix
> @@ -54,8 +54,18 @@ buildGraalvmNativeImage rec {
>        -s "https://api.github.com/repos/babashka/babashka/releases/latest" \
>        | jq -r '.tag_name')"
>  
> -    # v0.6.2 -> 0.6.2
> -    update-source-version babashka "''${latest_version/v/}"
> +    if [ $(update-source-version babashka-unwrapped "''${latest_version/v/}" --print-changes) = "[]" ]; then

Ah, I should probably wrap that `$(...)` expression in double quotes, too. Will do with the next round of addressing review feedback!
