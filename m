From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] make-desktopitem: refactoring, documentation and improvement
Date: Tue, 13 Oct 2020 22:22:13 +0000
Message-ID: <91790.rc504292313@nixpkgs.nixlore.dev>
In-Reply-To: <91790.patch.3a76d4caea59@nixpkgs.nixlore.dev>
References: <91790@nixpkgs.nixlore.dev> <91790.patch.3a76d4caea59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91790#discussion_r504292313
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/make-desktopitem/default.nix b/pkgs/build-support/make-desktopitem/default.nix
> @@ -1,50 +1,58 @@
> [...]
> -                         {k="StartupNotify"; v=startupNotify;}];
> +  # like builtins.toString, but null -> null instead of null -> ""
> +  nullableToString = value: if value == null then null else builtins.toString value;
>  
> -  valueNotNull = {k, v}: v != null;
> -  entriesToKeep = builtins.filter valueNotNull optionalEntriesList;
> +  # The [Desktop entry] section of the desktop file, as attribute set.
> +  mainSection = {

There are a lot of unnecessary double-quotes and parentheses here. We can argue about the first, but the second seems unnecessary.
