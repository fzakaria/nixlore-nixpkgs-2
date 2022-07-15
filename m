From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] iosevka-comfy: cleanup, 0.2.1 -> 0.3.1
Date: Fri, 15 Jul 2022 20:37:09 +0000
Message-ID: <181633.rc922500890@nixpkgs.nixlore.dev>
In-Reply-To: <181633.patch.8fd867f047b1@nixpkgs.nixlore.dev>
References: <181633@nixpkgs.nixlore.dev> <181633.patch.8fd867f047b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181633#discussion_r922500890
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/iosevka/comfy.nix b/pkgs/data/fonts/iosevka/comfy.nix
> @@ -1,14 +1,18 @@
> [...]
> +  version = "0.2.1";
> +  src = fetchFromGitHub {
> +    owner = "protesilaos";
> +    repo = "iosevka-comfy";
> +    rev = version;
> +    sha256 = "sha256-Ki3/8REmVb1XtvchdLZJ9Zc+EoP3LP9tvruuP/K1Xpo=";
> +  };
> +  privateBuildPlan = /. + ((builtins.unsafeDiscardStringContext src.outPath)

Why `unsafeDiscardStringContext`?

Doesn't `${src}/private-build-plans.toml` work?

Not sure if this counts as IFD, does it matter how it's used in makeIosevkaFont down below?

If it has to fetch it to evaluate the package hydra won't be happy.
