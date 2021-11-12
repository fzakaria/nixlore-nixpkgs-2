From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add a simple builder for merging self-contained NixOS modules
Date: Fri, 12 Nov 2021 20:02:06 +0000
Message-ID: <145507.rc748554484@nixpkgs.nixlore.dev>
In-Reply-To: <145507.patch.dab9defd7df8@nixpkgs.nixlore.dev>
References: <145507@nixpkgs.nixlore.dev> <145507.patch.dab9defd7df8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145507#discussion_r748554484
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/merge-nixos-modules/default.nix b/pkgs/build-support/merge-nixos-modules/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +    '';
> +
> +  importListScript = files: lib.concatMapStringsSep "\n" produceOneScript files;
> +
> +in
> +runCommand name
> +{
> +  buildInputs = [ nixpkgs-fmt nix ];

Sounds like native build inputs.
