From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Terraform cleanup
Date: Tue, 15 Jun 2021 09:53:07 +0000
Message-ID: <126919.rc651634011@nixpkgs.nixlore.dev>
In-Reply-To: <126919.patch.3919d7303074@nixpkgs.nixlore.dev>
References: <126919@nixpkgs.nixlore.dev> <126919.patch.3919d7303074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126919#discussion_r651634011
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform/default.nix b/pkgs/applications/networking/cluster/terraform/default.nix
> @@ -127,76 +143,47 @@ let
> [...]
> -    sha256 = "18f4a6l24s3cym7gk40agxikd90i56q84wziskw1spy9rgv2yx6d";
> -    vendorSha256 = "12hrpxay6k3kz89ihyhl91c4lw4wp821ppa245w9977fq09fhnx0";
> -    patches = [ ./provider-path-0_15.patch ];
> -    passthru = { inherit plugins; };
> -  });
> -
> -  terraform_1_0_0 = pluggable (generic {
> +  terraform_1_0_0 = mkTerraform {

The harm probably is already done, but `terraform_1_0_x` or `terraform_1_0` sounds more future-proof.

We want to be able to bump to a point release, if they do one.
