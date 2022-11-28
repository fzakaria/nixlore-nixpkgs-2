From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] qt6: add darwin support
Date: Mon, 28 Nov 2022 23:14:16 +0000
Message-ID: <202015.rc1034144321@nixpkgs.nixlore.dev>
In-Reply-To: <202015.rc1034120983@nixpkgs.nixlore.dev>
References: <202015@nixpkgs.nixlore.dev> <202015.rc1034120983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202015#discussion_r1034144321
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtbase.nix b/pkgs/development/libraries/qt-6/modules/qtbase.nix
> @@ -79,7 +86,7 @@
>  , dconf
>  , gtk3
>    # options
> -, libGLSupported ? true
> +, libGLSupported ? !stdenv.isDarwin

IMO if libGL is an explicitly Linux-specific thing, yes; if libGL is a thing on other platforms but not Darwin, no.
