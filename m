From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] adbfs-rootless: 2016-10-02 -> unstable-2023-03-21
Date: Wed, 10 May 2023 10:09:07 +0000
Message-ID: <231040.rc1189681005@nixpkgs.nixlore.dev>
In-Reply-To: <231040.rc1189678660@nixpkgs.nixlore.dev>
References: <231040@nixpkgs.nixlore.dev> <231040.rc1189678660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231040#discussion_r1189681005
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/adbfs-rootless/default.nix b/pkgs/development/mobile/adbfs-rootless/default.nix
> @@ -1,31 +1,30 @@
> [...]
>      # very ugly way of replacing the adb calls
> -    sed -e 's|"adb |"${adb}/bin/adb |g' \
> -        -i adbfs.cpp
> +    substituteInPlace adbfs.cpp \
> +      --replace '"adb' '"${android-tools}/bin/adb'
>    '';
>  
>    installPhase = ''

idk, it's `postPatch` not `patchPhase`, why is `runHook` needed?
