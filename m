From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualisation/containers: move to settings model for containersConf
Date: Tue, 06 Apr 2021 21:51:50 +0000
Message-ID: <118409.rc608204287@nixpkgs.nixlore.dev>
In-Reply-To: <118409.rc608196541@nixpkgs.nixlore.dev>
References: <118409@nixpkgs.nixlore.dev> <118409.rc608196541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118409#discussion_r608204287
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
> @@ -45,23 +42,10 @@ in
>        description = "Enable the OCI seccomp BPF hook";
>      };
>  
> -    containersConf = mkOption {
> -      default = {};
> +    settings = mkOption {

I changed it to a top level option because I'm unsure of how to handle the option prefix issue I get when using `mkRemovedOptionModule`
