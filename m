From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mmseqs2: init at 14-7e284
Date: Sun, 30 Oct 2022 10:07:58 +0000
Message-ID: <198609.rc1008825661@nixpkgs.nixlore.dev>
In-Reply-To: <198609.patch.ed7511ad0229@nixpkgs.nixlore.dev>
References: <198609@nixpkgs.nixlore.dev> <198609.patch.ed7511ad0229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198609#discussion_r1008825661
X-GitHub-Login: viraptor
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

What's the idea here? The default will always evaluate to false.
