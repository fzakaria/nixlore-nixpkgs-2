From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs-lib.formats: consistent comment support
Date: Thu, 06 Apr 2023 14:57:55 +0000
Message-ID: <224456.rc1159920453@nixpkgs.nixlore.dev>
In-Reply-To: <224456.rc1159883733@nixpkgs.nixlore.dev>
References: <224456@nixpkgs.nixlore.dev> <224456.rc1159883733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224456#discussion_r1159920453
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -60,14 +65,20 @@ rec {
> [...]
> +  yaml = {
> +    comment ? "Generated with Nix",
> +    ...
> +  }: {
>  
> -    generate = name: value: pkgs.callPackage ({ runCommand, remarshal }: runCommand name {
> +    generate = let
> +      addComment = lib.optionalString (comment != null) "echo ${lib.escapeShellArg (addCommentPrefix "#" comment)} > $out";

I'll look into it!
