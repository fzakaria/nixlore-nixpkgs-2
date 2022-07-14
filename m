From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] JabRef: build from source
Date: Thu, 14 Jul 2022 17:21:12 +0000
Message-ID: <162593.rc921399360@nixpkgs.nixlore.dev>
In-Reply-To: <162593.patch.2df7e1869949@nixpkgs.nixlore.dev>
References: <162593@nixpkgs.nixlore.dev> <162593.patch.2df7e1869949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162593#discussion_r921399360
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/jabref/default.nix b/pkgs/applications/office/jabref/default.nix
> @@ -1,74 +1,145 @@
> [...]
>    installPhase = ''
> -    mkdir -p $out/share/java $out/share/icons
> +    runHook preInstall
>  
> -    cp -r lib $out/lib
> +    install -dm755 $out/share/java/${pname}
> +    install -Dm644 LICENSE.md $out/share/licenses/${pname}/LICENSE.md
> +    install -Dm644 src/main/resources/icons/jabref.svg $out/share/pixmaps/${pname}.svg

Please don't substitute pname wherever possible.
