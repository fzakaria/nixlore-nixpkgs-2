From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinentry-mac: fix build with Darwin sandbox enabled
Date: Fri, 26 May 2023 16:42:05 +0000
Message-ID: <234111.rc1207058068@nixpkgs.nixlore.dev>
In-Reply-To: <234111.rc1206867852@nixpkgs.nixlore.dev>
References: <234111@nixpkgs.nixlore.dev> <234111.rc1206867852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234111#discussion_r1207058068
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pinentry/mac.nix b/pkgs/tools/security/pinentry/mac.nix
> @@ -32,6 +32,17 @@ stdenv.mkDerivation rec {
> [...]
>    '';
>  
> +  sandboxProfile = lib.optionalString stdenv.isDarwin ''
> +    (allow process-exec
> +      (literal "/usr/bin/ibtool")
> +      (literal "/usr/libexec/PlistBuddy")
> +      (regex "/Xcode.app/Contents/Developer/usr/bin/ibtool")
> +      (regex "/Xcode.app/Contents/Developer/usr/bin/xcodebuild"))

It’s pushed. I did try with PlistBuddy from xcbuild, but it doesn’t accept multiple `-c` arguments.
