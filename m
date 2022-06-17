From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ferdium: init at 6.0.0-nightly.40
Date: Fri, 17 Jun 2022 09:29:29 +0000
Message-ID: <173582.rc899945575@nixpkgs.nixlore.dev>
In-Reply-To: <173582.rc899931063@nixpkgs.nixlore.dev>
References: <173582@nixpkgs.nixlore.dev> <173582.rc899931063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173582#discussion_r899945575
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/ferdium/default.nix b/pkgs/applications/networking/instant-messengers/ferdium/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +let
> +  mkFranzDerivation' = mkFranzDerivation.override {
> +    xdg-utils = buildEnv {
> +      name = "xdg-utils-for-ferdi";
> +      paths = [
> +        xdg-utils
> +        (lib.hiPrio (writeShellScriptBin "xdg-open" ''
> +          unset GDK_BACKEND

If this is also done in the Franz derivation you can probably just add this directly to the `mkFranzDerivation` function instead of duplicating the code here.
