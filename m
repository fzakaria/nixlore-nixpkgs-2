From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] cudaPackages: bump default cudaPackages_11_7 -> cudaPackages_11_8
Date: Thu, 04 May 2023 19:02:59 +0000
Message-ID: <224927.rc1185407499@nixpkgs.nixlore.dev>
In-Reply-To: <224927@nixpkgs.nixlore.dev>
References: <224927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224927#discussion_r1185407499
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -11692,6 +11694,7 @@ self: super: with self; {
>  
>    tensorflowWithCuda = self.tensorflow.override {
>      cudaSupport = true;
> +    cudaPackages = pkgs.cudaPackages_11_7;

This way `(import nixpkgs { config.cudaSupport = true; }).tensorflow` still uses the default `cudaPackages`. I think we'd want to `tensorflow = self.tensorflow.override { cudaPackages = ...; }` instead.
