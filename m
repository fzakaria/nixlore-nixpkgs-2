From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] cudaPackages: bump default cudaPackages_11_7 -> cudaPackages_11_8
Date: Sat, 13 May 2023 15:56:47 +0000
Message-ID: <224927.rc1193007424@nixpkgs.nixlore.dev>
In-Reply-To: <224927.rc1191967725@nixpkgs.nixlore.dev>
References: <224927@nixpkgs.nixlore.dev> <224927.rc1191967725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224927#discussion_r1193007424
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -11692,6 +11698,7 @@ self: super: with self; {
>  
>    tensorflowWithCuda = self.tensorflow.override {
>      cudaSupport = true;
> +    cudaPackages = pkgs.cudaPackages_11_7;

@nviets just in case I didn't make myself clear: I meant that we should pass `cudaPackages = cudaPackages_11_8` earlier in `tensorflow-bin = ...` already. Then `tensorflow` and `tensorflowWithCuda` will automatically pick this up, since `tensorflow` inherits `cudaPackages` from `tensorflow-bin`, and `tensorflowWithCuda` is just `tensorflow.override { ... }`

Can't say I endorse all of this indirection, but in the current state of things this is the way to make `(import nixpkgs { config.cudaSupport = true; }).tensorflow` work correctly (and to ensure our CI does build the cuda version)
