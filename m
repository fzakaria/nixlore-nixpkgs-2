From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add Vosk offline speech recognition service
Date: Tue, 16 Aug 2022 13:22:49 +0000
Message-ID: <186917.rc946772130@nixpkgs.nixlore.dev>
In-Reply-To: <186917.patch.b2da849c1c4c@nixpkgs.nixlore.dev>
References: <186917@nixpkgs.nixlore.dev> <186917.patch.b2da849c1c4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186917#discussion_r946772130
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/vosk/kaldi.nix b/pkgs/tools/audio/vosk/kaldi.nix
> @@ -0,0 +1,125 @@
> [...]
> +    autoconf
> +    automake
> +    libtool
> +  ];
> +
> +  buildInputs = [
> +    gfortran.cc.lib
> +    openblas

```suggestion
    # Vosk’s guide states that their Kaldi fork requires OpenBLAS with CLAPACK.
    # However, it works just as well with regular OpenBLAS,
    # which also avoids introducing a different OpenBLAS derivation.
    openblas
```
