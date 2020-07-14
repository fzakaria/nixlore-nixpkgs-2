From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] lvm: cleanups
Date: Tue, 14 Jul 2020 09:04:07 +0000
Message-ID: <93024.rc454211933@nixpkgs.nixlore.dev>
In-Reply-To: <93024.patch.1a1e7237de90@nixpkgs.nixlore.dev>
References: <93024@nixpkgs.nixlore.dev> <93024.patch.1a1e7237de90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93024#discussion_r454211933
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/lvm.nix b/nixos/modules/tasks/lvm.nix
> @@ -1,17 +1,70 @@
> [...]
> +      '';
> +    })
> +    (mkIf (cfg.dmeventd.enable || cfg.boot.thin.enable) {
> +      boot.initrd.preLVMCommands = ''
> +          mkdir -p /etc/lvm
> +          cat << EOF >> /etc/lvm/lvm.conf
> +          ${optionalString cfg.thin.enable ''
> +            global/thin_check_executable = "$(which thin_check)"

```suggestion
            global/thin_check_executable = "$(command -v thin_check)"
```
