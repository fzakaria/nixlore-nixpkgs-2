From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compiler-rt: build builtins on darwin
Date: Wed, 07 Sep 2022 10:08:18 +0000
Message-ID: <186575.rc964649700@nixpkgs.nixlore.dev>
In-Reply-To: <186575.rc963654944@nixpkgs.nixlore.dev>
References: <186575@nixpkgs.nixlore.dev> <186575.rc963654944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186575#discussion_r964649700
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/11/compiler-rt/default.nix b/pkgs/development/compilers/llvm/11/compiler-rt/default.nix
> @@ -15,7 +15,8 @@ stdenv.mkDerivation {
>    inherit version;
>    src = fetch "compiler-rt" "0x1j8ngf1zj63wlnns9vlibafq48qcm72p4jpaxkmkb4qw0grwfy";
>  
> -  nativeBuildInputs = [ cmake python3 libllvm.dev ];
> +  nativeBuildInputs = [ cmake python3 libllvm.dev ]
> +     ++ lib.optional stdenv.isDarwin xcbuild.xcrun;

Okay then, I was concerned because it's located under the xcbuild umbrella. Since it isn't really related to xcode, wouldn't it be best to give it a more fitting name and put it somewhere else?
