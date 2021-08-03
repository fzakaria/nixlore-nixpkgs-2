From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/security/sgx: init
Date: Tue, 03 Aug 2021 23:11:14 +0000
Message-ID: <129432.rc682160273@nixpkgs.nixlore.dev>
In-Reply-To: <129432.patch.1da7b6b1284d@nixpkgs.nixlore.dev>
References: <129432@nixpkgs.nixlore.dev> <129432.patch.1da7b6b1284d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129432#discussion_r682160273
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/intel-sgx/default.nix b/pkgs/os-specific/linux/intel-sgx/default.nix
> @@ -0,0 +1,296 @@
> [...]
> +  dontUseCmakeConfigure = true;
> +
> +  meta = with lib; {
> +    description = "Intel SGX for Linux";
> +    homepage = "https://01.org/intel-softwareguard-extensions";
> +    license = licenses.bsd3;
> +    maintainers = with maintainers; [ citadelcore ];
> +    platforms = platforms.linux;

The packages also only work on `x86_64`:

```suggestion
    platforms = [ "x86_64-linux" ];
```
