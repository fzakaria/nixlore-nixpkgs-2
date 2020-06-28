From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdl-dump: init at unstable-2020-02-05
Date: Sun, 28 Jun 2020 18:09:51 +0000
Message-ID: <91714.rc446680637@nixpkgs.nixlore.dev>
In-Reply-To: <91714.patch.fd2c8f40e359@nixpkgs.nixlore.dev>
References: <91714@nixpkgs.nixlore.dev> <91714.patch.fd2c8f40e359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91714#discussion_r446680637
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/hdl-dump/default.nix b/pkgs/tools/filesystems/hdl-dump/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    owner = "AKuHAK";
> +    repo  = "hdl-dump";
> +    rev = "b0d74679eaeb404cdfd5c43ec8fd18d9e2bbb038";
> +    sha256 = "1k6m4px14cr0i8f4fpk4f1wp0sk4isbnbhib1vl7r4yg7564y1j1";
> +  };
> +
> +  buildPhase = ''
> +    make DEBUG=no

A custom `buildPhase` isn't required for this, rather you can just use `makeFlags = [ "DEBUG=no" ];`.
