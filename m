From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rizin: init at unstable-2021-01-13
Date: Thu, 14 Jan 2021 09:20:17 +0000
Message-ID: <109305.rc557248967@nixpkgs.nixlore.dev>
In-Reply-To: <109305.patch.09cfcfe2d405@nixpkgs.nixlore.dev>
References: <109305@nixpkgs.nixlore.dev> <109305.patch.09cfcfe2d405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109305#discussion_r557248967
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/rizin/default.nix b/pkgs/development/tools/analysis/rizin/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  version = "unstable-2021-01-13";
> +
> +  src = fetchFromGitHub {
> +    owner = "rizinorg";
> +    repo = "rizin";
> +    rev = "ca2471ae9596176c656f065ed74c480f13784e1b";
> +    sha256 = "0qigy1px0jy74c5ig73dc2fqjcy6vcy76i25dx9r3as6zfpkkaxj";
> +  };

They still rely on git to set versions etc:

https://github.com/rizinorg/rizin/blob/d4964454765539c61cce7f3f845f8d7fe3a3f076/Makefile#L60

In our radare2 build we generate those automatically (see python script).
