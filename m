From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] arrayfire: 3.7.3 -> 3.9.0
Date: Thu, 24 Aug 2023 17:08:46 +0000
Message-ID: <250753.rc1304632815@nixpkgs.nixlore.dev>
In-Reply-To: <250753.patch.12eb3a5731af@nixpkgs.nixlore.dev>
References: <250753@nixpkgs.nixlore.dev> <250753.patch.12eb3a5731af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250753#discussion_r1304632815
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrayfire/default.nix b/pkgs/development/libraries/arrayfire/default.nix
> @@ -1,91 +1,177 @@
> [...]
> -, cudaSupport ? config.cudaSupport
> -, cudatoolkit
> -, darwin
> +, span-lite
> +, stdenv
> +, doCheck ? false
> +, withCPU ? true
> +, withCuda ? config.cudaSupport

I notice this changes the attribute name `cudaSupport -> withCuda` which people may have already been using. I see how the new naming is more consistent (`withCPU`, `withOpenCL`, so `withCuda`), but I suspect that `cudaSupport` is used more often across nixpkgs, and it's the status quo name since the expression has already been using it.

Personally, I don't mind renaming and I'll approve the PR even if you keep this extra change. I do think, however, there are more reasons to keep the old name than not to
