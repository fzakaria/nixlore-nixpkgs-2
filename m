From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pomerium: 0.17.1 -> 0.19.0
Date: Sun, 04 Sep 2022 22:13:09 +0000
Message-ID: <187775.rc962376097@nixpkgs.nixlore.dev>
In-Reply-To: <187775.patch.16215285cd14@nixpkgs.nixlore.dev>
References: <187775@nixpkgs.nixlore.dev> <187775.patch.16215285cd14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187775#discussion_r962376097
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/envoy/default.nix b/pkgs/servers/http/envoy/default.nix
> @@ -48,26 +49,21 @@ buildBazelPackage rec {
> [...]
> +
> +    # Use system Python.
> +    sed -i -e '/python_interpreter_target =/d' -e '/@python3_10/d' bazel/python_dependencies.bzl
>    '';
>  
>    patches = [
> -    # make linux/tcp.h relative. drop when upgrading to >1.21
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
