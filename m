From: "malte-v" <malte-v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n2n: init at 2.8
Date: Sun, 11 Jul 2021 22:14:09 +0000
Message-ID: <129914.rc667542497@nixpkgs.nixlore.dev>
In-Reply-To: <129914.rc667536031@nixpkgs.nixlore.dev>
References: <129914@nixpkgs.nixlore.dev> <129914.rc667536031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129914#discussion_r667542497
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/n2n/default.nix b/pkgs/tools/networking/n2n/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ autoreconfHook pkg-config ];
> +
> +  postPatch = ''
> +    patchShebangs autogen.sh
> +  '';
> +

~This runs the configure script twice, since `autogen.sh` already calls `autoreconf`. I've applied the suggestion but consider this suboptimal.~ Welp, looks like running the configure script twice is intended.
