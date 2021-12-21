From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualisation: implement kubevirt config
Date: Tue, 21 Dec 2021 09:17:02 +0000
Message-ID: <151482.rc772959076@nixpkgs.nixlore.dev>
In-Reply-To: <151482.patch.e96e5ddd1fd3@nixpkgs.nixlore.dev>
References: <151482@nixpkgs.nixlore.dev> <151482.patch.e96e5ddd1fd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151482#discussion_r772959076
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/kubevirt.nix b/nixos/modules/virtualisation/kubevirt.nix
> @@ -0,0 +1,36 @@
> [...]
> +  boot.kernelParams = [ "console=tty0" ];
> +  boot.loader.grub.device = "/dev/vda";
> +  boot.loader.timeout = 0;
> +
> +  # Allow root logins
> +  services.openssh = {
> +    enable = true;
> +    permitRootLogin = "prohibit-password";

that is the default. so we could remove that?
