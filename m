From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/environment: accept path for variables and sessionVariables
Date: Sun, 18 Dec 2022 18:33:47 +0000
Message-ID: <201427.rc1051646320@nixpkgs.nixlore.dev>
In-Reply-To: <201427.rc1025290575@nixpkgs.nixlore.dev>
References: <201427@nixpkgs.nixlore.dev> <201427.rc1025290575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201427#discussion_r1051646320
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/shells-environment.nix b/nixos/modules/config/shells-environment.nix
> @@ -42,8 +42,8 @@ in
>          strings.  The latter is concatenated, interspersed with colon
>          characters.
>        '';
> -      type = with types; attrsOf (either str (listOf str));
> -      apply = mapAttrs (n: v: if isList v then concatStringsSep ":" v else v);
> +      type = with types; attrsOf (oneOf [ str path (listOf str) ]);
> +      apply = mapAttrs (n: v: if isList v then concatStringsSep ":" v else "${v}");

@roberth is this good to merge?
