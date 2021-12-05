From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sgx-psw: init package and module
Date: Sun, 05 Dec 2021 11:37:57 +0000
Message-ID: <148593.rc762549073@nixpkgs.nixlore.dev>
In-Reply-To: <148593.patch.d6cc0ad96e0a@nixpkgs.nixlore.dev>
References: <148593@nixpkgs.nixlore.dev> <148593.patch.d6cc0ad96e0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148593#discussion_r762549073
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sgx/psw/default.nix b/pkgs/os-specific/linux/sgx/psw/default.nix
> @@ -0,0 +1,188 @@
> [...]
> +  dontUseCmakeConfigure = true;
> +
> +  # Randomly fails if enabled
> +  enableParallelBuilding = false;
> +
> +  buildFlags = [
> +    "psw_install_pkg"
> +  ] ++ lib.optional debug [

```suggestion
  ] ++ lib.optionals debug [
```
