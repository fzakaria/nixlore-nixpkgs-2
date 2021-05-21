From: "kennyballou" <kennyballou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs-modes: add buildInputs override for erlang
Date: Fri, 21 May 2021 18:19:32 +0000
Message-ID: <123911.rc637116884@nixpkgs.nixlore.dev>
In-Reply-To: <123911.rc637111615@nixpkgs.nixlore.dev>
References: <123911@nixpkgs.nixlore.dev> <123911.rc637111615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123911#discussion_r637116884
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

I see now, `pkgs.perl` and `pkgs.perl530` are clearly not the same.  I'll forcepush a change to simply `pkgs.perl`.
