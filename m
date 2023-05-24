From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocfft: split kernel compilation into separate derivations
Date: Wed, 24 May 2023 04:03:28 +0000
Message-ID: <230881.rc1203388663@nixpkgs.nixlore.dev>
In-Reply-To: <230881.patch.9dc0b2f3b5fe@nixpkgs.nixlore.dev>
References: <230881@nixpkgs.nixlore.dev> <230881.patch.9dc0b2f3b5fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230881#discussion_r1203388663
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rocfft/default.nix b/pkgs/development/libraries/rocfft/default.nix
> @@ -1,199 +1,246 @@
> [...]
> -      mv $out/bin/rocfft_rtc_helper $out
> -      rm -r $out/bin/*
> -      mv $out/rocfft_rtc_helper $out/bin
> +  # To avoid output limit exceeded errors in hydra, we build kernel
> +  # device libs and the kernel RTC cache database in separate derivations
> +  #
> +  # TODO: Figure out why parallel linking isn't working with hipcc
> +  # (-fuse-ld=lld is used by default in rocmClangStdenv)

I haven't really figured out why the linker doesn't run in parallel - but I don't think it should block this PR, since it'll fix the hydra build.
