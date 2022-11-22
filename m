From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests: add ROCm and amdvlk tests
Date: Tue, 22 Nov 2022 15:38:52 +0000
Message-ID: <200757.rc1029496699@nixpkgs.nixlore.dev>
In-Reply-To: <200757.patch.fded5825fde7@nixpkgs.nixlore.dev>
References: <200757@nixpkgs.nixlore.dev> <200757.patch.fded5825fde7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200757#discussion_r1029496699
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rocm-opencl-icd/test.nix b/pkgs/development/libraries/rocm-opencl-icd/test.nix
> @@ -0,0 +1,19 @@
> [...]
> +  testScript = ''
> +    # Test fails if the number of platforms is 0
> +    clinfo | grep -E 'Number of platforms * [1-9]'
> +    rocm-smi | grep -A1 GPU
> +  '';
> +
> +  meta = with lib.maintainers; {
> +    maintainers = [ Flakebi ];

May want to change this and the other new ``meta.maintainers`` added to ``teams.rocm.members``.
