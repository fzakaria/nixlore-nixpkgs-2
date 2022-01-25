From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixinsight: init at 1.8.8-12
Date: Tue, 25 Jan 2022 14:02:15 +0000
Message-ID: <155159.rc791741973@nixpkgs.nixlore.dev>
In-Reply-To: <155159.rc791113548@nixpkgs.nixlore.dev>
References: <155159@nixpkgs.nixlore.dev> <155159.rc791113548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155159#discussion_r791741973
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/pixinsight/default.nix b/pkgs/applications/graphics/pixinsight/default.nix
> @@ -0,0 +1,127 @@
> [...]
> +    "--set QT_ENABLE_HIGHDPI_SCALING 0"
> +    "--set QT_SCALE_FACTOR 1"
> +    "--set QT_LOGGING_RULES '*=false'"
> +    "--set QTWEBENGINEPROCESS_PATH $out/opt/PixInsight/bin/libexec/QtWebEngineProcess"
> +  ];
> +  dontWrapQtApps = true;
> +  postFixup = ''
> +    wrapProgram $out/opt/PixInsight/bin/PixInsight ${builtins.toString qtWrapperArgs}

This leads to an error unfortunately. `makeWrapper doesn't understand the arg "QTWEBENGINEPROCESS_PATH"`. Would it be okay to leave it as is? I also find the nix string interpolation more readable.
