From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add functions and documentation for escaping systemd Exec* directives
Date: Sun, 09 Jan 2022 09:45:21 +0000
Message-ID: <154113.rc780757522@nixpkgs.nixlore.dev>
In-Reply-To: <154113.patch.40a35299fa30@nixpkgs.nixlore.dev>
References: <154113@nixpkgs.nixlore.dev> <154113.patch.40a35299fa30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154113#discussion_r780757522
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/writing-modules.chapter.md b/nixos/doc/manual/development/writing-modules.chapter.md
> @@ -153,6 +164,48 @@ in {
> [...]
> +with lib;
> +
> +let
> +  cfg = config.services.echo;
> +  echoAll = pkgs.writeScript "echo-all" ''
> +    #! ${pkgs.runtimeShell}
> +    for s in "$@"; do
> +      echo "$s"

`"$s"` can eval to `"-e"`
