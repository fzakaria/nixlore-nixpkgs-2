From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/vmware-host: init at 16.2.3
Date: Fri, 29 Apr 2022 19:29:14 +0000
Message-ID: <169966.rc862089510@nixpkgs.nixlore.dev>
In-Reply-To: <169966.patch.59e6af3dc14f@nixpkgs.nixlore.dev>
References: <169966@nixpkgs.nixlore.dev> <169966.patch.59e6af3dc14f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169966#discussion_r862089510
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/vmware/default.nix b/pkgs/os-specific/linux/vmware/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +    for module in "vmmon-only" "vmnet-only"; do
> +      substituteInPlace "./$module/Makefile" \
> +        --replace '/lib/modules/' "${kernel.dev}/lib/modules/" \
> +        --replace '$(shell uname -r)' "${kernel.modDirVersion}" \
> +        --replace /bin/grep "${gnugrep}/bin/grep"
> +    done
> +

Here too.
