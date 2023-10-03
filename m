From: "AurelienRichez" <AurelienRichez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk21, openjfx21: init at 21
Date: Tue, 03 Oct 2023 12:01:57 +0000
Message-ID: <258507.rc1343987765@nixpkgs.nixlore.dev>
In-Reply-To: <258507.r1654968447@nixpkgs.nixlore.dev>
References: <258507@nixpkgs.nixlore.dev> <258507.r1654968447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258507#discussion_r1343987765
X-GitHub-Login: AurelienRichez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/temurin-bin/jdk-linux.nix b/pkgs/development/compilers/temurin-bin/jdk-linux.nix
> @@ -23,4 +23,7 @@ in
>  
>    jdk-20 = common { sourcePerArch = sources.jdk.openjdk20; };
>    jre-20 = common { sourcePerArch = sources.jre.openjdk20; };
> +
> +  jdk-21 = common { sourcePerArch = sources.jdk.openjdk21; };
> +  jre-21 = common { sourcePerArch = sources.jre.openjdk21; };

related: Do we need to wait for the actual release of temurin (I'm not familiar with the usual way these things are decided for nixpkgs) ? I don't know when they will be able to release.

The [doc](https://github.com/openjdk/jdk/blob/master/doc/building.md) says 
>  rule of thumb is that the boot JDK for building JDK major version N should be a JDK of major version N-1

So it seems that bootstraping with a jdk20 binary is not out of the ordinary.
