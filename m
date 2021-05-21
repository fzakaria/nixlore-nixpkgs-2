From: "kennyballou" <kennyballou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs-modes: add buildInputs override for erlang
Date: Fri, 21 May 2021 18:12:15 +0000
Message-ID: <123911.rc637112896@nixpkgs.nixlore.dev>
In-Reply-To: <123911.rc637111615@nixpkgs.nixlore.dev>
References: <123911@nixpkgs.nixlore.dev> <123911.rc637111615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123911#discussion_r637112896
X-GitHub-Login: kennyballou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs-modes/melpa-packages.nix b/pkgs/applications/editors/emacs-modes/melpa-packages.nix
> @@ -116,6 +116,13 @@ let
>            stripDebugList = [ "share" ];
>          });
>  
> +        erlang = super.erlang.overrideAttrs (attrs: {
> +          buildInputs = attrs.buildInputs ++ [
> +            pkgs.perl530

That's a good question.  The configure script of erlang seems to suggest 5 and I thought `pkgs.perl` and `pkgs.perl530` point to the same thing.  I'll try building with a different version of perl and update if it works with a new version.
