From: "madjam002" <madjam002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] temporal-cli: combine temporal-cli and tctl
Date: Sun, 30 Apr 2023 11:41:15 +0000
Message-ID: <217280.rc1181216122@nixpkgs.nixlore.dev>
In-Reply-To: <217280.patch.f326911cb926@nixpkgs.nixlore.dev>
References: <217280@nixpkgs.nixlore.dev> <217280.patch.f326911cb926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217280#discussion_r1181216122
X-GitHub-Login: madjam002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/temporal-cli/default.nix b/pkgs/applications/networking/cluster/temporal-cli/default.nix
> @@ -1,35 +1,79 @@
> [...]
> +
> +    vendorHash = "sha256-ld59ADHnlgsCA2mzVhdq6Vb2aa9rApvFxs3NpHiCKxo=";
> +
> +    nativeBuildInputs = [ installShellFiles ];
> +
> +    excludedPackages = [ "./cmd/docgen" ];
> +
> +    ldflags = [ "-s" "-w" ];

Also needs `"-X=github.com/temporalio/cli/headers.Version=${version}"`
for certain commands to function e.g `temporal workflow describe`
