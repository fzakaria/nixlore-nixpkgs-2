From: "kazcw" <kazcw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lesspipe: fix cross-compile
Date: Mon, 11 Oct 2021 02:28:31 +0000
Message-ID: <141028.rc725750761@nixpkgs.nixlore.dev>
In-Reply-To: <141028.rc725395144@nixpkgs.nixlore.dev>
References: <141028@nixpkgs.nixlore.dev> <141028.rc725395144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141028#discussion_r725750761
X-GitHub-Login: kazcw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lesspipe/default.nix b/pkgs/tools/misc/lesspipe/default.nix
> @@ -1,11 +1,16 @@
> [...]
> +  nativeBuildInputs = [ perl ];
>    buildInputs = [ perl ];
> -  preConfigure = "patchShebangs .";
> +  configurePhase = ''
> +    patchShebangs --build configure
> +    ./configure --prefix=$out --shell=${runtimeShell} --yes
> +  '';
> +  buildPhase = "patchShebangs --host .";

Ok, a508b7e is based on these suggestions. I have done the same testing as before: it seems to run right on x86_64, and it builds and the shebangs look right when cross-compiling Aarch64 from x86_64.
