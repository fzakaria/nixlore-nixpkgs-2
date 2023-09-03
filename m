From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openresolv: add gnused and dbus to PATH
Date: Sun, 03 Sep 2023 22:01:42 +0000
Message-ID: <236255.rc1314322813@nixpkgs.nixlore.dev>
In-Reply-To: <236255.patch.17ad94eabdb7@nixpkgs.nixlore.dev>
References: <236255@nixpkgs.nixlore.dev> <236255.patch.17ad94eabdb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236255#discussion_r1314322813
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openresolv/default.nix b/pkgs/tools/networking/openresolv/default.nix
> @@ -27,7 +27,8 @@ stdenv.mkDerivation rec {
>    installFlags = [ "SYSCONFDIR=$(out)/etc" ];
>  
>    postInstall = ''
> -    wrapProgram "$out/sbin/resolvconf" --set PATH "${coreutils}/bin"
> +    wrapProgram "$out/sbin/resolvconf" \
> +      --set PATH "${coreutils}/bin:${gnused}/bin:${dbus}/bin"

Can you use `lib.makeBinPath` ?
