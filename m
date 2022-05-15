From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] (k)vdo: init
Date: Sun, 15 May 2022 00:15:47 +0000
Message-ID: <154981.rc873088341@nixpkgs.nixlore.dev>
In-Reply-To: <154981.patch.6a8face381e3@nixpkgs.nixlore.dev>
References: <154981@nixpkgs.nixlore.dev> <154981.patch.6a8face381e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154981#discussion_r873088341
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/lvm.nix b/nixos/modules/tasks/lvm.nix
> @@ -61,6 +63,32 @@ in {
> [...]
>          (bin: "global/${bin}_executable = ${pkgs.thin-provisioning-tools}/bin/${bin}")
>          [ "thin_check" "thin_dump" "thin_repair" "cache_check" "cache_dump" "cache_repair" ];
> +
> +      environment.systemPackages = [ pkgs.thin-provisioning-tools ];
> +    })
> +    (mkIf cfg.boot.vdo.enable {
> +      boot = {
> +        initrd = {

Can you add a test in the `installer.nix` tests to make sure this initrd stuff actually works?
