From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wait-for-it: init at unstable-2020-02-05
Date: Fri, 19 Jun 2020 09:41:18 +0000
Message-ID: <89493.rc442738997@nixpkgs.nixlore.dev>
In-Reply-To: <89493.rc442536277@nixpkgs.nixlore.dev>
References: <89493@nixpkgs.nixlore.dev> <89493.rc442536277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89493#discussion_r442738997
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/wait-for-it/default.nix b/pkgs/tools/networking/wait-for-it/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "vishnubob";
> +    repo = "wait-for-it";
> +    rev = "c096cface5fbd9f2d6b037391dfecae6fde1362e";
> +    sha256 = "1k1il4bk8l2jmfrrcklznc8nbm69qrjgxm20l02k01vhv2m2jc85";
> +  };
> +  installPhase = ''

Though note that with explicit phases, you exclude those not listed, for example `patchPhase`, so adding `patches` field will not work. See also https://github.com/NixOS/nixpkgs/issues/28910
