From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dune-release: init at 1.3.3
Date: Thu, 25 Jun 2020 16:25:24 +0000
Message-ID: <91485.rc445683727@nixpkgs.nixlore.dev>
In-Reply-To: <91485.patch.ca8a57027b91@nixpkgs.nixlore.dev>
References: <91485@nixpkgs.nixlore.dev> <91485.patch.ca8a57027b91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91485#discussion_r445683727
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/opam-core/default.nix b/pkgs/development/ocaml-modules/opam-core/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  # get rid of check for curl at configure time
> +  # opam-core does not call curl at run time
> +  configureFlags = [ "--disable-checks" ];
> +
> +  meta = with lib; {
> +    inherit (opam.meta) homepage;
> +    description = "Small standard library extensions, and generic system interaction modules used by opam";
> +    maintainers = with maintainers; [ sternenseemann ];

Should there be a `license` attribute?
