From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] qscintilla: fix build on darwin
Date: Wed, 15 Dec 2021 15:17:46 +0000
Message-ID: <150595.rc769725536@nixpkgs.nixlore.dev>
In-Reply-To: <150595.patch.b8504e9b84e2@nixpkgs.nixlore.dev>
References: <150595@nixpkgs.nixlore.dev> <150595.patch.b8504e9b84e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150595#discussion_r769725536
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9013,7 +9013,15 @@ with pkgs;
>  
>    qprint = callPackage ../tools/text/qprint { };
>  
> -  qscintilla = callPackage ../development/libraries/qscintilla { };
> +  qscintilla = if stdenv.isDarwin then

This can now migrate to `libsForQt5.qscintilla`
