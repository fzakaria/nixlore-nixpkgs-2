From: "enderger" <enderger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lbry: init at 0.50.2
Date: Tue, 13 Apr 2021 02:48:25 +0000
Message-ID: <119281.rc612089890@nixpkgs.nixlore.dev>
In-Reply-To: <119281.rc612084961@nixpkgs.nixlore.dev>
References: <119281@nixpkgs.nixlore.dev> <119281.rc612084961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119281#discussion_r612089890
X-GitHub-Login: enderger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/lbry/default.nix b/pkgs/applications/video/lbry/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    ln -s $LBRY_PATH/lbry.png $out/share/icons/hicolor/256x256/lbry.png
> +    ln -s $LBRY_PATH/lbry.desktop $out/share/applications/lbry.desktop
> +    substituteInPlace $LBRY_PATH/lbry.desktop \
> +      --replace AppRun $out/bin/lbry
> +
> +    runHook postInstall
> +  '';
> +}

Also, I can confirm that upstream does not support non-x86_64 (with ARM locked out due to a need to build from source using electron-builder, something which I have failed to do after much effort)
