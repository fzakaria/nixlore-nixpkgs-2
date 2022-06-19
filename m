From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vmware-guest: Remove the video driver
Date: Sun, 19 Jun 2022 08:13:14 +0000
Message-ID: <175445.rc901066400@nixpkgs.nixlore.dev>
In-Reply-To: <175445.patch.5157246aa4fd@nixpkgs.nixlore.dev>
References: <175445@nixpkgs.nixlore.dev> <175445.patch.5157246aa4fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175445#discussion_r901066400
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/vmware-guest.nix b/nixos/modules/virtualisation/vmware-guest.nix
> @@ -64,7 +64,6 @@ in
>      environment.etc.vmware-tools.source = "${open-vm-tools}/etc/vmware-tools/*";
>  
>      services.xserver = mkIf (!cfg.headless) {
> -      videoDrivers = mkOverride 50 [ "vmware" ];

Should probably be readded without the mkForce
