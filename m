From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: fix build on darwin
Date: Tue, 09 Aug 2022 11:15:20 +0000
Message-ID: <185714.rc941211706@nixpkgs.nixlore.dev>
In-Reply-To: <185714.patch.6c181fcbd07f@nixpkgs.nixlore.dev>
References: <185714@nixpkgs.nixlore.dev> <185714.patch.6c181fcbd07f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185714#discussion_r941211706
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
> @@ -65,6 +67,9 @@
>  , systemdSupport ? stdenv.isLinux
>  }:
>  
> +let
> +  cmakeBool = x: if x then "ON" else "OFF";

Why this change?
