From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add functions and documentation for escaping systemd Exec* directives
Date: Sun, 09 Jan 2022 09:35:20 +0000
Message-ID: <154113.rc780756400@nixpkgs.nixlore.dev>
In-Reply-To: <154113.patch.40a35299fa30@nixpkgs.nixlore.dev>
References: <154113@nixpkgs.nixlore.dev> <154113.patch.40a35299fa30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154113#discussion_r780756400
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/writing-modules.chapter.md b/nixos/doc/manual/development/writing-modules.chapter.md
> @@ -153,6 +164,48 @@ in {
> [...]
> +::: {#exec-escaping-example .example}
> +::: {.title}
> +**Example: Escaping in Exec directives**
> +:::
> +```nix
> +{ config, lib, pkgs, utils, ... }:
> +
> +with lib;

I wouldn't recommend `with`, because it will disable scope checking in tools like rnix-lsp (language server).
