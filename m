From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] podman: add nvidia runtime support
Date: Fri, 08 Jan 2021 20:21:32 +0000
Message-ID: <108547.rc554171631@nixpkgs.nixlore.dev>
In-Reply-To: <108547.patch.890a298409c4@nixpkgs.nixlore.dev>
References: <108547@nixpkgs.nixlore.dev> <108547.patch.890a298409c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108547#discussion_r554171631
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/podman.nix b/nixos/modules/virtualisation/podman.nix
> @@ -78,21 +88,37 @@ in
> [...]
>  
> +      assertions = [
> +        {
> +          assertion = cfg.dockerCompat -> !config.virtualisation.docker.enable;
> +          message = "Option dockerCompat conflicts with docker";
> +        }
> +        {
> +          assertion = cfg.enableNvidia -> !config.virtualisation.docker.enableNvidia;

I plan to remove this restriction in a follow up PR.
