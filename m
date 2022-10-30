From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mmseqs2: init at 14-7e284
Date: Sun, 30 Oct 2022 10:42:40 +0000
Message-ID: <198609.rc1008830609@nixpkgs.nixlore.dev>
In-Reply-To: <198609.rc1008825661@nixpkgs.nixlore.dev>
References: <198609@nixpkgs.nixlore.dev> <198609.rc1008825661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198609#discussion_r1008830609
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/mmseqs2/default.nix b/pkgs/applications/science/biology/mmseqs2/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +, stdenv
> +, fetchFromGitHub
> +, cmake
> +, xxd
> +, perl
> +, enableAvx2 ? stdenv.hostPlatform.avx2Support
> +, enableSse4_1 ? stdenv.hostPlatform.sse4_1Support
> +, enableMpi ? (false && !stdenv.isDarwin)

I wanted it to be false when the target is darwin, but I should use the variable as "enablaMpi && !stdenv.isDarwin" when calling.
Also, I misunderstood that MPI is not available in darwin, so I will change it to merely false.
