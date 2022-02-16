From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rnote: init at 0.3.4
Date: Wed, 16 Feb 2022 16:31:43 +0000
Message-ID: <156699.rc808202782@nixpkgs.nixlore.dev>
In-Reply-To: <156699.rc807856777@nixpkgs.nixlore.dev>
References: <156699@nixpkgs.nixlore.dev> <156699.rc807856777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156699#discussion_r808202782
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/rnote/default.nix b/pkgs/applications/graphics/rnote/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +  cargoDeps = rustPlatform.fetchCargoTarball {
> +    inherit src;
> +    name = "${pname}-${version}";
> +    hash = "sha256-vnLesWXdqNzlWNQsUVy03kfmcDNazQ1BbizQDoG1kgM=";
> +  };
> +
> +  nativeBuildInputs = [
> +    cargo

I think we want to use `rustPlatform.rust.cargo` here to not mix and match rust/cargo versions.
