From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildRustPackage: factor out setting up .cargo/config to cargoSetupHook
Date: Tue, 09 Feb 2021 10:54:58 +0000
Message-ID: <112500.rc572786631@nixpkgs.nixlore.dev>
In-Reply-To: <112500.patch.4a4da22674b0@nixpkgs.nixlore.dev>
References: <112500@nixpkgs.nixlore.dev> <112500.patch.4a4da22674b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112500#discussion_r572786631
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tokenizers/default.nix b/pkgs/development/python-modules/tokenizers/default.nix
> @@ -60,19 +61,22 @@ in rustPlatform.buildRustPackage rec {
> [...]
> +    sha256 = "sha256-BUiF89lw/QCbifGVD50VpKUl/U+0Kz/508nSaCAdi2k=";
> +  };
>  
>    sourceRoot = "source/bindings/python";
>  
>    nativeBuildInputs = [
> -    pipInstallHook
> +    cargo

cargo and rustc are always required for the hook, right? If so we can include them by default like pytestCheckHook included pytest to make the hook easier to use and remove the inherit.
