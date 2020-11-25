From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corosync: 2.4.3 -> 2.4.5
Date: Wed, 25 Nov 2020 09:31:52 +0000
Message-ID: <104857.rc530227184@nixpkgs.nixlore.dev>
In-Reply-To: <104857.rc530225286@nixpkgs.nixlore.dev>
References: <104857@nixpkgs.nixlore.dev> <104857.rc530225286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104857#discussion_r530227184
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/corosync/default.nix b/pkgs/servers/corosync/default.nix
> @@ -9,11 +9,13 @@
>  with stdenv.lib;
>  
>  stdenv.mkDerivation rec {
> -  name = "corosync-2.4.3";
> +  pname = "corosync";
> +  version = "2.4.5";
> +  name = "${pname}-${version}";

You could argue that it won't hurt if it's here and used in `src`, but we'd like to get rid of direct usages of `name` in derivations due to evaluation of repology (can't find right now the links to discussions..).
