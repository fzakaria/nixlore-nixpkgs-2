From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roomeqwizard: init at 5.20.4
Date: Thu, 11 Nov 2021 12:11:13 +0000
Message-ID: <145322.rc747447501@nixpkgs.nixlore.dev>
In-Reply-To: <145322.rc746427201@nixpkgs.nixlore.dev>
References: <145322@nixpkgs.nixlore.dev> <145322.rc746427201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145322#discussion_r747447501
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/roomeqwizard/default.nix b/pkgs/applications/audio/roomeqwizard/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +  ./installer -q -varfile response.varfile
> +
> +  mkdir -p $out/bin $out/share/icons/hicolor/256x256/apps
> +  makeWrapper $out/share/roomeqwizard/roomeqwizard $out/bin/roomeqwizard \
> +    --set INSTALL4J_JAVA_HOME_OVERRIDE ${jdk8}
> +
> +  cp -r "$desktopItem/share/applications" $out/share/
> +  cp $out/share/roomeqwizard/.install4j/s_*.png "$out/share/icons/hicolor/256x256/apps/${pname}.png"

Hmmm, might be okay to do that here but substituting every occurrence possible makes the code harder to read.
