From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/containers: add oci-seccomp-bpf-hook
Date: Mon, 31 Aug 2020 12:51:18 +0000
Message-ID: <96761.rc480108345@nixpkgs.nixlore.dev>
In-Reply-To: <96761.rc480105319@nixpkgs.nixlore.dev>
References: <96761@nixpkgs.nixlore.dev> <96761.rc480105319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96761#discussion_r480108345
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
> @@ -112,10 +112,16 @@ in
>  
>    config = lib.mkIf cfg.enable {
>  
> +    environment.systemPackages = [ pkgs.oci-seccomp-bpf-hook ];

Ah I think we do not need it at all because the hook already specifies the full path to the binary.
