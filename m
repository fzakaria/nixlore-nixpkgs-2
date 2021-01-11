From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.isgx: init at 2.11
Date: Mon, 11 Jan 2021 13:06:24 +0000
Message-ID: <109013.rc555032963@nixpkgs.nixlore.dev>
In-Reply-To: <109013.patch.5d5ed1a59cc4@nixpkgs.nixlore.dev>
References: <109013@nixpkgs.nixlore.dev> <109013.patch.5d5ed1a59cc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109013#discussion_r555032963
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/isgx/default.nix b/pkgs/os-specific/linux/isgx/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  meta = {
> +    description = "Intel SGX Linux Driver";
> +    homepage = "https://github.com/intel/linux-sgx-driver";
> +    license = with lib.licenses; [ bsd3 gpl2 ];
> +    maintainers = with lib.maintainers; [ oxalica ];
> +    platforms = lib.platforms.linux;
> +  };

```suggestion
  meta = with lib; {
    description = "Intel SGX Linux Driver";
    homepage = "https://github.com/intel/linux-sgx-driver";
    license = with licenses; [ bsd3 gpl2 ];
    maintainers = with maintainers; [ oxalica ];
    platforms = platforms.linux;
  };
```
