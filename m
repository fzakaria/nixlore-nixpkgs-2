From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] make-desktopitem: refactoring, documentation and improvement
Date: Tue, 13 Oct 2020 22:46:39 +0000
Message-ID: <91790.rc504301349@nixpkgs.nixlore.dev>
In-Reply-To: <91790.rc504291488@nixpkgs.nixlore.dev>
References: <91790@nixpkgs.nixlore.dev> <91790.rc504291488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91790#discussion_r504301349
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/make-desktopitem/default.nix b/pkgs/build-support/make-desktopitem/default.nix
> @@ -1,50 +1,58 @@
> [...]
> +  nullableToString = value: if value == null then null else builtins.toString value;
>  
> -  valueNotNull = {k, v}: v != null;
> -  entriesToKeep = builtins.filter valueNotNull optionalEntriesList;
> +  # The [Desktop entry] section of the desktop file, as attribute set.
> +  mainSection = {
> +    "Type" = toString type;
> +    "Exec" = (nullableToString exec);

The `exec` key is optional, as per the spec. If `Type=Application`, then "The Exec key is required if DBusActivatable is not set to true.".
