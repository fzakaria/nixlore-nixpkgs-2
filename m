From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roomeqwizard: init at 5.20.4
Date: Thu, 18 Nov 2021 19:27:21 +0000
Message-ID: <145322.rc752559412@nixpkgs.nixlore.dev>
In-Reply-To: <145322.patch.96d3ab5d5ca3@nixpkgs.nixlore.dev>
References: <145322@nixpkgs.nixlore.dev> <145322.patch.96d3ab5d5ca3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145322#discussion_r752559412
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/roomeqwizard/default.nix b/pkgs/applications/audio/roomeqwizard/default.nix
> @@ -0,0 +1,118 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin $out/lib/udev/rules.d $out/share/icons/hicolor/256x256/apps
> +    makeWrapper $out/share/roomeqwizard/roomeqwizard $out/bin/roomeqwizard \
> +      --set INSTALL4J_JAVA_HOME_OVERRIDE ${jdk8} \
> +      --prefix PATH : ${lib.makeBinPath [ coreutils gnused gawk ]}

In 5.19 `egrep` was also needed in `$PATH` (which is part of the `gnugrep` package).
