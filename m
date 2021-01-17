From: "vq" <vq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lxi-tools: init at 1.21
Date: Sun, 17 Jan 2021 11:34:36 +0000
Message-ID: <107227.rc559168157@nixpkgs.nixlore.dev>
In-Reply-To: <107227.rc550917459@nixpkgs.nixlore.dev>
References: <107227@nixpkgs.nixlore.dev> <107227.rc550917459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107227#discussion_r559168157
X-GitHub-Login: vq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/liblxi/default.nix b/pkgs/development/libraries/liblxi/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "lxi-tools";
> +    repo = "liblxi";
> +    rev = "v${version}";
> +    sha256 = "129m0k2wrlgs25qkskynljddqspasla1x8iq51vmg38nhnilpqf6";
> +  };
> +
> +  preConfigure = "./autogen.sh";

That preConfigure-line is indeed not required with autoreconfHook.  I've removed it from both liblxi and lxi-tools.
