From: "DerGuteMoritz" <DerGuteMoritz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] babashka: use upstream version of Clojure tools
Date: Thu, 12 Oct 2023 09:44:19 +0000
Message-ID: <257473.rc1356569700@nixpkgs.nixlore.dev>
In-Reply-To: <257473.rc1356555668@nixpkgs.nixlore.dev>
References: <257473@nixpkgs.nixlore.dev> <257473.rc1356555668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257473#discussion_r1356569700
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-graalvm-native-image/default.nix b/pkgs/build-support/build-graalvm-native-image/default.nix
> @@ -13,6 +13,7 @@
>  , nativeImageBuildArgs ? [
>      (lib.optionalString stdenv.isDarwin "-H:-CheckToolchain")
>      "-H:Name=${executable}"
> +    "-march=compatiblity"

Ah damn, I copied & pasted it from https://github.com/NixOS/nixpkgs/pull/257473#discussion_r1355216818 and didn't notice the typo! How did you? The tests didn't fail after all :thinking: Anyway, fixed now. Also rebased the branch once more for good measure.
