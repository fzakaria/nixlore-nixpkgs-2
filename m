From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.wayland: init at 0.2
Date: Thu, 15 Apr 2021 07:27:30 +0000
Message-ID: <119429.rc613821518@nixpkgs.nixlore.dev>
In-Reply-To: <119429.patch.fe0c35ba89c2@nixpkgs.nixlore.dev>
References: <119429@nixpkgs.nixlore.dev> <119429.patch.fe0c35ba89c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119429#discussion_r613821518
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/wayland/default.nix b/pkgs/development/ocaml-modules/wayland/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://github.com/talex5/ocaml-wayland/releases/download/v${version}/wayland-v${version}.tbz";
> +    sha256 = "4eb323e42a8c64e9e49b15a588342bfcc1e99640305cb261d128c75612d9458c";
> +  };
> +
> +  propagatedBuildInputs = [
> +    xmlm

The `xmlm` library needs not be propagated (only used to build the `wayland-scanner-ocaml` binary program.
