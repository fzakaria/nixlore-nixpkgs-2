From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proycon-wayout: init at 0.1.3
Date: Wed, 19 Oct 2022 05:14:44 +0000
Message-ID: <192871.rc998949629@nixpkgs.nixlore.dev>
In-Reply-To: <192871@nixpkgs.nixlore.dev>
References: <192871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192871#discussion_r998949629
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/proycon-wayout/remove-werror.patch b/pkgs/tools/wayland/proycon-wayout/remove-werror.patch
> @@ -0,0 +1,12 @@
> [...]
> +index 2a0ca5f..a4f7a51 100644
> +--- a/meson.build
> ++++ b/meson.build
> +@@ -6,7 +6,6 @@ project(
> +   default_options: [
> +     'c_std=c11',
> +     'warning_level=3',
> +-    'werror=true',

This should be done with substiteInPlace in postPatch to avoid patch apply conflicts.
