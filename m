From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sysctl: raise default `vm.max_map_count` to 1048576
Date: Sun, 18 Jun 2023 19:46:54 +0000
Message-ID: <238459.rc1233367778@nixpkgs.nixlore.dev>
In-Reply-To: <238459.rc1233366919@nixpkgs.nixlore.dev>
References: <238459@nixpkgs.nixlore.dev> <238459.rc1233366919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238459#discussion_r1233367778
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/sysctl.nix b/nixos/modules/config/sysctl.nix
> @@ -72,5 +72,9 @@ in
>      # Disable YAMA by default to allow easy debugging.
>      boot.kernel.sysctl."kernel.yama.ptrace_scope" = mkDefault 0;
>  
> +    # Improve compatibility with applications that allocate
> +    # a lot of memory, like modern games
> +    boot.kernel.sysctl."vm.max_map_count" = mkDefault 1048576;
> +

It was already there. (Notice that there isn't a new line *before*)
Unless it was wrong before...
