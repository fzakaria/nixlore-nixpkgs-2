From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] nixos-render-docs: init, use for some manual rendering to docbook
Date: Thu, 26 Jan 2023 18:38:17 +0000
Message-ID: <212684.rc1088211696@nixpkgs.nixlore.dev>
In-Reply-To: <212684.rc1088208877@nixpkgs.nixlore.dev>
References: <212684@nixpkgs.nixlore.dev> <212684.rc1088208877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212684#discussion_r1088211696
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/__init__.py b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/__init__.py
> @@ -47,16 +48,10 @@ def render(self, src: str) -> str:
> [...]
>  def convertMD(options: Dict[str, Any]) -> str:
> -    def optionIs(option: Dict[str, Any], key: str, typ: str) -> bool:
> -        if key not in option: return False
> -        if type(option[key]) != dict: return False
> -        if '_type' not in option[key]: return False
> -        return option[key]['_type'] == typ
> -
>      def convertCode(name: str, option: Dict[str, Any], key: str):

definitely could be, but the main script is historically full of mypy strict errors (unlike the final nixos-render-docs). we opted to not clutter the splitting up of the huge script into parts with type fixes in the main script, but if so desired we can fix them all too.
