From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-tools: init at 31.0.0p1
Date: Fri, 22 Apr 2022 17:56:59 +0000
Message-ID: <124992.rc856458068@nixpkgs.nixlore.dev>
In-Reply-To: <124992.rc855856418@nixpkgs.nixlore.dev>
References: <124992@nixpkgs.nixlore.dev> <124992.rc855856418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124992#discussion_r856458068
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1039,6 +1039,10 @@ in
>  
>    analog = callPackage ../tools/admin/analog {};
>  
> +  android-tools = lowPrio (callPackage ../tools/misc/android-tools {
> +    stdenv = if stdenv.targetPlatform.isAarch64 then gcc10Stdenv else stdenv;

Was likely required for https://github.com/NixOS/nixpkgs/pull/124992#issuecomment-852043128 ;)
