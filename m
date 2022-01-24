From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixinsight: init at 1.8.8-12
Date: Mon, 24 Jan 2022 20:10:19 +0000
Message-ID: <155159.rc791113778@nixpkgs.nixlore.dev>
In-Reply-To: <155159.patch.41075e290047@nixpkgs.nixlore.dev>
References: <155159@nixpkgs.nixlore.dev> <155159.patch.41075e290047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155159#discussion_r791113778
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/pixinsight/default.nix b/pkgs/applications/graphics/pixinsight/default.nix
> @@ -0,0 +1,127 @@
> [...]
> +    "--set QTWEBENGINEPROCESS_PATH $out/opt/PixInsight/bin/libexec/QtWebEngineProcess"
> +  ];
> +  dontWrapQtApps = true;
> +  postFixup = ''
> +    wrapProgram $out/opt/PixInsight/bin/PixInsight ${builtins.toString qtWrapperArgs}
> +  '';
> +
> +  meta = with lib; {

Could you add `meta.mainProgram`?
