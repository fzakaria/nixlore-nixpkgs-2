From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jprofiler: new package
Date: Fri, 01 Jul 2022 11:18:44 +0000
Message-ID: <178813.rc911872726@nixpkgs.nixlore.dev>
In-Reply-To: <178813.patch.84a29ac20803@nixpkgs.nixlore.dev>
References: <178813@nixpkgs.nixlore.dev> <178813.patch.84a29ac20803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178813#discussion_r911872726
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/java/jprofiler/default.nix b/pkgs/development/tools/java/jprofiler/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +      rm -rf $out/bin/linux-armhf
> +      rm -rf $out/bin/linux-musl*
> +
> +      for f in $(find $out/bin -type f -executable); do
> +        wrapProgram $f --set JAVA_HOME "${jdk.home}"
> +      done
> +
> +      install -Dm644 "${desktopItem}/share/applications/"* \

Use installDesktopItems
