From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] surge: 1.8.1 -> 1.9.0
Date: Sat, 22 May 2021 04:24:20 +0000
Message-ID: <123937.rc637351886@nixpkgs.nixlore.dev>
In-Reply-To: <123937.patch.de3f9557a42d@nixpkgs.nixlore.dev>
References: <123937@nixpkgs.nixlore.dev> <123937.patch.de3f9557a42d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123937#discussion_r637351886
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/surge/default.nix b/pkgs/applications/audio/surge/default.nix
> @@ -1,41 +1,46 @@
> [...]
>    postPatch = ''
>      substituteInPlace src/common/SurgeStorage.cpp --replace "/usr/share/Surge" "$out/share/surge"
>      substituteInPlace src/linux/UserInteractionsLinux.cpp --replace '"zenity' '"${zenity}/bin/zenity'
> -    substituteInPlace vstgui.surge/vstgui/lib/platform/linux/x11fileselector.cpp --replace /usr/bin/zenity ${zenity}/bin/zenity
> -    patchShebangs scripts/linux/emit-vector-piggy
> -    patchShebangs scripts/linux/generate-lv2-ttl
> +    patchShebangs scripts/linux/
> +    # cp -r $extraContent/Skins/ resources/data/skins

this is commented out, is it actually needed?
