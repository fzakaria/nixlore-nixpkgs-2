From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pot: init at 0.5.0
Date: Fri, 26 May 2023 19:17:56 +0000
Message-ID: <232836.rc1207229898@nixpkgs.nixlore.dev>
In-Reply-To: <232836.patch.d35c7d8370f8@nixpkgs.nixlore.dev>
References: <232836@nixpkgs.nixlore.dev> <232836.patch.d35c7d8370f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232836#discussion_r1207229898
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pot/default.nix b/pkgs/applications/misc/pot/default.nix
> @@ -0,0 +1,126 @@
> [...]
> +
> +  preInstall = ''
> +    mv target/release/bundle/deb/*/data/usr/ $out
> +  '';
> +
> +  preFixup = ''
> +    gappsWrapperArgs+=(
> +      --prefix LD_LIBRARY_PATH ':' ${lib.makeLibraryPath [ libayatana-appindicator ]}

Can we avoid using LD_LIBRARY_PATH?
