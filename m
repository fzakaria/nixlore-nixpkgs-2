From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Paperwork 2.0
Date: Sat, 31 Oct 2020 20:10:15 +0000
Message-ID: <102235.rc515534464@nixpkgs.nixlore.dev>
In-Reply-To: <102235.patch.74b9066a3949@nixpkgs.nixlore.dev>
References: <102235@nixpkgs.nixlore.dev> <102235.patch.74b9066a3949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102235#discussion_r515534464
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4302,7 +4306,10 @@ in {
>  
>    paperspace = callPackage ../development/python-modules/paperspace { };
>  
> +  openpaperwork-core = callPackage ../applications/office/paperwork/opencore.nix { };
> +  openpaperwork-gtk = callPackage ../applications/office/paperwork/opengtk.nix { };

```suggestion
  openpaperwork-core = callPackage ../applications/office/paperwork/core.nix { };
  openpaperwork-gtk = callPackage ../applications/office/paperwork/gtk.nix { };
```

Although what about exposing all these parts behind a single paperwork attribute set instead, eg. `paperwork.core`, `paperwork.gkt`, ...?
