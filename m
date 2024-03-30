From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjfx: fix withWebKit
Date: Sat, 30 Mar 2024 15:25:18 +0000
Message-ID: <222971.rc1545436102@nixpkgs.nixlore.dev>
In-Reply-To: <222971.patch.9dbcdd82da64@nixpkgs.nixlore.dev>
References: <222971@nixpkgs.nixlore.dev> <222971.patch.9dbcdd82da64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222971#discussion_r1545436102
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/openjfx/11.nix b/pkgs/development/compilers/openjdk/openjfx/11.nix
> @@ -83,7 +91,26 @@ in makePackage {
>      substituteInPlace build.gradle \
>        --replace 'mavenCentral()' 'mavenLocal(); maven { url uri("${deps}") }' \
>        --replace 'name: SWT_FILE_NAME' "files('$swtJar')"
> -  '';
> +  '' +
> +  (if withWebKit then ''

Instead of `if cond then "..." else ""` you could use `lib.optionalString cond "..."`
