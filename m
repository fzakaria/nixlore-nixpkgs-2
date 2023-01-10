From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/podman, podman: switch to `netavark` network stack
Date: Tue, 10 Jan 2023 15:33:49 +0000
Message-ID: <199965.rc1065930745@nixpkgs.nixlore.dev>
In-Reply-To: <199965.patch.6859de6992d3@nixpkgs.nixlore.dev>
References: <199965@nixpkgs.nixlore.dev> <199965.patch.6859de6992d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199965#discussion_r1065930745
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/podman/default.nix b/nixos/modules/virtualisation/podman/default.nix
> @@ -27,24 +26,13 @@ let
> [...]
> -  '';
> -
>  in
>  {
>    imports = [
> -    ./dnsname.nix
> +    (lib.mkRemovedOptionModule [ "virtualisation" "podman" "defaultNetwork" "dnsname" ]
> +      "Use virtualisation.podman.defaultNetwork.settings.dns_enabled instead.")

Why is this not a rename instead?
