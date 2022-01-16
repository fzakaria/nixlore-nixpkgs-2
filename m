From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcc: 0.23.0 -> 0.24.0
Date: Sun, 16 Jan 2022 07:02:14 +0000
Message-ID: <155080.c1013822743@nixpkgs.nixlore.dev>
In-Reply-To: <155080@nixpkgs.nixlore.dev>
References: <155080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155080#issuecomment-1013822743
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry if I sounded rude, I appreciate the effort (and pain we keep getting put through with this...)
> 
> For what it's worth, I've tried yet another approach: package whatever libbpf commit bcc has as submodule, so both bcc and bpftrace use the same version. There are a couple of deprecation warnings but it built fine and bpftrace appears to work, so that might be a way forward, but I haven't taken the time to check all other users of libbpf still work: what do you think?
> 
> I've also just asked upstream when they plan on releasing here: [libbpf/libbpf#440](https://github.com/libbpf/libbpf/issues/440)
> 
> Here's a diff from master with what I tested (should probably also change libbpf "version" field to something '0.7-pre'ish to be clean):
> 
> ```
> diff --git a/pkgs/os-specific/linux/bcc/default.nix b/pkgs/os-specific/linux/bcc/default.nix
> index caeaed455f7e..ecae3ae86d9f 100644
> --- a/pkgs/os-specific/linux/bcc/default.nix
> +++ b/pkgs/os-specific/linux/bcc/default.nix
> @@ -7,7 +7,7 @@
>  
>  python.pkgs.buildPythonApplication rec {
>    pname = "bcc";
> -  version = "0.23.0";
> +  version = "0.24.0";
>  
>    disabled = !stdenv.isLinux;
>  
> @@ -15,7 +15,7 @@ python.pkgs.buildPythonApplication rec {
>      owner = "iovisor";
>      repo = "bcc";
>      rev = "v${version}";
> -    sha256 = "sha256-iLVUwJTDQ8Bn38sgHOcIR8TYxIB+gIlfTgr9+gPU0gE=";
> +    sha256 = "sha256-KrhbNQzdfzQaxe/V2x1Pa0kroD4YcXW1+lC+NWnLKns=";
>    };
>    format = "other";
>  
> diff --git a/pkgs/os-specific/linux/libbpf/default.nix b/pkgs/os-specific/linux/libbpf/default.nix
> index daee83e61dbc..59a7c6a210bb 100644
> --- a/pkgs/os-specific/linux/libbpf/default.nix
> +++ b/pkgs/os-specific/linux/libbpf/default.nix
> @@ -17,8 +17,8 @@ stdenv.mkDerivation rec {
>    src = fetchFromGitHub {
>      owner = "libbpf";
>      repo = "libbpf";
> -    rev = "v${version}";
> -    sha256 = "sha256-/MLPflnfooe7Wjy8M3CTowAi5oYpscruSkDsaVzhmYQ=";
> +    rev = "22411acc4b2c846868fd570b2d9f3b016d2af2cb";
> +    sha256 = "sha256-323QUh1zn4nKhJY+eQcReM3uIrWWi8aqkwEsLA+Oog0=";
>    };
>  
>    nativeBuildInputs = [ pkg-config ];
> @@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
>  
>    postInstall = ''
>      # install linux's libbpf-compatible linux/btf.h
> -    install -Dm444 ../include/uapi/linux/btf.h -t $out/include/linux
> +    install -Dm444 ../include/uapi/linux/*.h -t $out/include/linux
>    '';
>  
>    # FIXME: Multi-output requires some fixes to the way the pkg-config file is
> ```

I did not perceived it as rude, I think you are just in a better position to fix it. If you open this as a PR, I will review and merge it.
