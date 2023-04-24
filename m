From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] stdenv: begin work on 256b bootstrap i.e. Trusting Trust
Date: Mon, 24 Apr 2023 12:51:09 +0000
Message-ID: <227914.rc1175238146@nixpkgs.nixlore.dev>
In-Reply-To: <227914.patch.d0594d2f4230@nixpkgs.nixlore.dev>
References: <227914@nixpkgs.nixlore.dev> <227914.patch.d0594d2f4230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227914#discussion_r1175238146
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/trusting-trust/stage0-posix/sources.nix b/pkgs/os-specific/linux/trusting-trust/stage0-posix/sources.nix
> @@ -0,0 +1,40 @@
> [...]
> +    sha256 = "1kn8mpx104ij9gxifl10dbyalizyn3ifszj5i3msidvr5k7ciay1";
> +  };
> +
> +  stage0-posix-x86-src = builtins.fetchTarball {
> +    url = "https://github.com/oriansj/stage0-posix-x86/archive/56e6b8df3e95f4bc04f8b420a4cd8c82c70b9efa.tar.gz";
> +    sha256 = "0fih58js6kpflbx9bkl3ikpmbxljlfpg36s78dnaiy6nim36aw7d";
> +  };
> +}

These are all included in https://github.com/oriansj/stage0's submodules. Why not pin that repo in a single fetchgit?
