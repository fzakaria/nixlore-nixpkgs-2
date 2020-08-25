From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] charliecloud: 0.12 -> 0.18
Date: Tue, 25 Aug 2020 15:23:46 +0000
Message-ID: <95888.rc476534909@nixpkgs.nixlore.dev>
In-Reply-To: <95888.rc476291750@nixpkgs.nixlore.dev>
References: <95888@nixpkgs.nixlore.dev> <95888.rc476291750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95888#discussion_r476534909
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/charliecloud/default.nix b/pkgs/applications/virtualization/charliecloud/default.nix
> @@ -1,35 +1,30 @@
> [...]
>      rev = "v${version}";
> -    sha256 = "177rcf1klcxsp6x9cw75cmz3y2izgd1hvi1rb9vc6iz9qx1nmk3v";
> +    sha256 = "0x2kvp95ld0yii93z9i0k9sknfx7jkgy4rkw9l369fl7f73ghsiq";
>    };
>  
> -  buildInputs = [ python ];
> +  nativeBuildInputs = [ autoreconfHook ];
> +  propagatedBuildInputs = [ python3 docker ] ++ (with python3Packages; [ lark-parser requests ]);

> This code is lines 147–156 of `lib/base.sh`, and I think that's where you would patch it.

Thanks for the pointer. That would need quite some patching, since there a lot of programs are executed that are expected to be in `PATH`, besides `docker` I saw `tar`, `gnused`, `gzip`, and `coreutils` in that file. In pure Nix environments, such packages cannot be expected to be in the environment.

Currently it's probably the easiest to wrap all programs with `makeWrapper` to construct `PATH` and disable the `sudo docker` functionality (and expect users to add themselves to the `docker` group).

I will leave it up to @bzizou to file any issues, since I do not know charliecloud.
