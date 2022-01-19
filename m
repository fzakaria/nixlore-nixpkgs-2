From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signalbackup-tools: init at 20220107
Date: Wed, 19 Jan 2022 15:30:02 +0000
Message-ID: <150763.rc787868799@nixpkgs.nixlore.dev>
In-Reply-To: <150763.rc786835930@nixpkgs.nixlore.dev>
References: <150763@nixpkgs.nixlore.dev> <150763.rc786835930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150763#discussion_r787868799
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signalbackup-tools/default.nix b/pkgs/applications/networking/instant-messengers/signalbackup-tools/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    owner = "bepaald";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sB8/xQgSORtwupcwSejKUhHoz04exdYS0ymefw9wXDQ=";
> +  };
> +
> +  # Remove when Apple SDK is >= 10.13
> +  patches = lib.optional (stdenv.system == "x86_64-darwin") ./apple-sdk-missing-utimensat.patch;

but then it will most likely be forgotten when the package is updated from someone not being on x86_64-darwin.
