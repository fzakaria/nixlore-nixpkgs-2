From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos: public evalSystemConfiguration interface
Date: Sat, 18 Mar 2023 20:16:10 +0000
Message-ID: <221109.rc1141145855@nixpkgs.nixlore.dev>
In-Reply-To: <221109.rc1138187278@nixpkgs.nixlore.dev>
References: <221109@nixpkgs.nixlore.dev> <221109.rc1138187278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221109#discussion_r1141145855
X-GitHub-Login: blaggacao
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

removing that comment and (maybe) flagging for a follow up PR.
