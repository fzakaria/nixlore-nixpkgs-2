From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libbpf: Use kernel sources instead of mirror
Date: Tue, 31 May 2022 17:42:11 +0000
Message-ID: <175622.rc885924940@nixpkgs.nixlore.dev>
In-Reply-To: <175622.rc885880387@nixpkgs.nixlore.dev>
References: <175622@nixpkgs.nixlore.dev> <175622.rc885880387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175622#discussion_r885924940
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/libbpf/default.nix b/pkgs/os-specific/linux/libbpf/default.nix
> @@ -1,37 +1,28 @@
> [...]
>  
> -  passthru.tests = {
> -    bpf = nixosTests.bpf;
> -  };
> +  passthru.tests = { inherit (nixosTests) bpf; };
>  
> -  postInstall = ''
> -    # install linux's libbpf-compatible linux/btf.h

It would mean we'd have to rebuild every package that used the headers for every kernel version!  It's pretty much never a problem to use a newer version of the headers, so `linuxHeaders` is usually the latest version of Linux.
