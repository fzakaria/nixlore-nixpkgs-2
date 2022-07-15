From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixVersions.nix_2_10: init at 2.10.0
Date: Fri, 15 Jul 2022 14:31:31 +0000
Message-ID: <181180.rc922225268@nixpkgs.nixlore.dev>
In-Reply-To: <181180.rc922222773@nixpkgs.nixlore.dev>
References: <181180@nixpkgs.nixlore.dev> <181180.rc922222773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181180#discussion_r922225268
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/common.nix b/pkgs/tools/package-management/nix/common.nix
> @@ -176,6 +177,7 @@ self = stdenv.mkDerivation {
>    installFlags = [ "sysconfdir=$(out)/etc" ];
>  
>    doInstallCheck = true;
> +  installCheckTarget = if atLeast210 then "installcheck" else null;

I was trying to reduce the number of rebuild, but given that a lot of old versions were removed, this wouldn't have made a deep dent.
