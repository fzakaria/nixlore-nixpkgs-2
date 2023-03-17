From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos: public evalSystemConfiguration interface
Date: Fri, 17 Mar 2023 00:22:42 +0000
Message-ID: <221109.rc1139480755@nixpkgs.nixlore.dev>
In-Reply-To: <221109.rc1138187278@nixpkgs.nixlore.dev>
References: <221109@nixpkgs.nixlore.dev> <221109.rc1138187278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221109#discussion_r1139480755
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
> @@ -482,7 +482,8 @@ in
>                '';
>                type = lib.mkOptionType {
>                  name = "Toplevel NixOS config";
> -                merge = loc: defs: (import "${toString config.nixpkgs}/nixos/lib/eval-config.nix" {
> +                # TODO (during review): clarify whether `lib` be extended with nixos-lib - remove this comment
> +                merge = loc: defs: ((import "${toString config.nixpkgs}/nixos/lib" {}).evalSystemConfiguration {

The point of a container is to have a strong barrier between it and the host. That includes evaluation afaic.
Conflating the Nixpkgs library and the `nixpkgs` flake `lib` was a huge mistake, but expensive to fix. :(
