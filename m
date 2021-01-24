From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kicad: add srcs parameter to allow configuring kicad versions
Date: Sun, 24 Jan 2021 05:01:22 +0000
Message-ID: <100066.rc563238172@nixpkgs.nixlore.dev>
In-Reply-To: <100066.patch.f2cb2c447d1b@nixpkgs.nixlore.dev>
References: <100066@nixpkgs.nixlore.dev> <100066.patch.f2cb2c447d1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100066#discussion_r563238172
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/default.nix b/pkgs/applications/science/electronics/kicad/default.nix
> @@ -1,68 +1,192 @@
> [...]
> +    repo = "kicad-i18n";
> +    rev = versionsImport.${baseName}.libVersion.libSources.i18n.rev;
> +    sha256 = versionsImport.${baseName}.libVersion.libSources.i18n.sha256;
> +  };
>  
> -  versions =  import ./versions.nix;
> -  versionConfig = versions.${baseName};
> +  libSrcFetch = name: fetchFromGitLab {

one of the goals of my rewrite was to simplify default.nix to be as much as possible just the wrapper
code related to building the components that get tied together here should be in base.nix or libraries.nix respectively
