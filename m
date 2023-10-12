From: "DerGuteMoritz" <DerGuteMoritz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] babashka: use upstream version of Clojure tools
Date: Thu, 12 Oct 2023 13:16:48 +0000
Message-ID: <257473.rc1356808399@nixpkgs.nixlore.dev>
In-Reply-To: <257473.rc1356555668@nixpkgs.nixlore.dev>
References: <257473@nixpkgs.nixlore.dev> <257473.rc1356555668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257473#discussion_r1356808399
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

Thanks for the info, much appreciated :pray: I roughly knew that that's happening but since the overall checks status was "success", I didn't bother to check. Looks like these test jobs are configured to be allowed to fail? But it still makes sense to check them when they do I guess! *makes mental note*

Anyway, hope we're good to go now finally :sweat_drops:
