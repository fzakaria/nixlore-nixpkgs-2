From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinegrow: init at 6.3
Date: Tue, 22 Feb 2022 08:31:10 +0000
Message-ID: <157304.rc811688768@nixpkgs.nixlore.dev>
In-Reply-To: <157304.rc809873693@nixpkgs.nixlore.dev>
References: <157304@nixpkgs.nixlore.dev> <157304.rc809873693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157304#discussion_r811688768
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/pinegrow/default.nix b/pkgs/applications/editors/pinegrow/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    runHook preInstall
> +    mkdir -p $out/share/applications
> +    mkdir -p $out/bin
> +    unzip $src -d $out
> +    substituteInPlace $out/Pinegrow.desktop \
> +      --replace 'Exec=sh -c "$(dirname %k)/PinegrowLibrary"' 'Exec=sh -c "$out/bin/Pinegrow"'
> +    mv $out/Pinegrow.desktop $out/share/applications/Pinegrow.desktop
> +    ln -s $out/PinegrowLibrary $out/bin/Pinegrow

ok, I just pushed an updated commit with your suggestion. If you are fine with the changes so far, I can squash the commits
