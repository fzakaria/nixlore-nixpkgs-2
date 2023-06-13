From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darwin-builder: use port 31022 by default
Date: Tue, 13 Jun 2023 23:27:52 +0000
Message-ID: <236389.rc1228801922@nixpkgs.nixlore.dev>
In-Reply-To: <236389.rc1223938689@nixpkgs.nixlore.dev>
References: <236389@nixpkgs.nixlore.dev> <236389.rc1223938689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236389#discussion_r1228801922
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -1003,8 +1026,14 @@ in
> [...]
>        };
> +      certs = mkIf cfg.useHostCerts {
> +        source = ''"$TMPDIR"/certs'';
> +        target = "/etc/ssl/certs";
> +      };
>      };
>  
> +    security.pki.enable = mkIf cfg.useHostCerts false;

I've updated the name of the option to `security.pki.installCACerts`. I like the idea of supporting mutable CA files, however I would prefer not to do it in this PR as I think it would be out of the scope of this PR and potentially quite complex.
