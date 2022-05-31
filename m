From: "jsoo1" <jsoo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libbpf: Use kernel sources instead of mirror
Date: Tue, 31 May 2022 16:52:03 +0000
Message-ID: <175622.rc885880387@nixpkgs.nixlore.dev>
In-Reply-To: <175622.patch.a41c78ad07f0@nixpkgs.nixlore.dev>
References: <175622@nixpkgs.nixlore.dev> <175622.patch.a41c78ad07f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175622#discussion_r885880387
X-GitHub-Login: jsoo1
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

It seems to me that if you want to use libbpf, you also must use the linux headers for your `linuxPackages`. I think perhaps it might be useful to make `linuxHeaders` a propagated input. That might mean making the headers a proper `linuxPackage` as well, but I am unsure if there is a good reason it is not, already.
