From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualisation/containers: move to settings model for containersConf
Date: Tue, 06 Apr 2021 19:47:16 +0000
Message-ID: <118409.rc608134037@nixpkgs.nixlore.dev>
In-Reply-To: <118409.patch.7c36ce8d3a94@nixpkgs.nixlore.dev>
References: <118409@nixpkgs.nixlore.dev> <118409.patch.7c36ce8d3a94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118409#discussion_r608134037
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
> @@ -46,22 +38,9 @@ in
> [...]
> -      default = {};
> +      type = toml.type;
> +      default = { };
>        description = "containers.conf configuration";
> -      type = types.submodule {
> -        options = {
> -
> -          extraConfig = mkOption {

`extraConfig` needs an `mkRemovedOptionModule`.
