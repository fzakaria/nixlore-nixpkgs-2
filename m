From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocaml-protoc-plugin: init at 4.3.1
Date: Fri, 11 Aug 2023 20:16:14 +0000
Message-ID: <248155.rc1291740601@nixpkgs.nixlore.dev>
In-Reply-To: <248155.patch.bb810b125328@nixpkgs.nixlore.dev>
References: <248155@nixpkgs.nixlore.dev> <248155.patch.bb810b125328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248155#discussion_r1291740601
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocaml-protoc-plugin/default.nix b/pkgs/development/ocaml-modules/ocaml-protoc-plugin/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +  duneVersion = "3";
> +
> +  minimalOcamlVersion = "4.08";
> +
> +  src = fetchFromGitHub {
> +    owner = "issuu";
> +    repo = pname;

Please don't use this.

`repo = pname;` is nice for DRY but creates a binding that goes too far.

See further information about this here: https://github.com/nix-community/nixpkgs-lint/issues/21
