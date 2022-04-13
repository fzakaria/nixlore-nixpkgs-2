From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Wed, 13 Apr 2022 07:08:16 +0000
Message-ID: <161788.rc849148977@nixpkgs.nixlore.dev>
In-Reply-To: <161788.rc849141224@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev> <161788.rc849141224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#discussion_r849148977
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/calamares/nixos-extensions-paths.patch b/pkgs/tools/misc/calamares/nixos-extensions-paths.patch
> @@ -0,0 +1,46 @@
> [...]
> +     s_haveExtraDirs = !( s_extraConfigDirs.isEmpty() && s_extraDataDirs.isEmpty() );
> + }
> +
> ++void
> ++setNixosDirs()
> ++{
> ++    s_extraConfigDirs << "/run/current-system/sw/share/calamares/";
> ++    s_extraDataDirs << "/run/current-system/sw/share/calamares/";

That would make sense, I'll test it tomorrow and see, however since I made the patch in the first place I think at least at some point that was not enough
