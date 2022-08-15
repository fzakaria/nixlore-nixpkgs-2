From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] PyQt6: init at 6.4.0
Date: Mon, 15 Aug 2022 02:45:53 +0000
Message-ID: <186689.rc945393139@nixpkgs.nixlore.dev>
In-Reply-To: <186689.rc945367604@nixpkgs.nixlore.dev>
References: <186689@nixpkgs.nixlore.dev> <186689.rc945367604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186689#discussion_r945393139
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/hooks/qmake-hook.sh b/pkgs/development/libraries/qt-6/hooks/qmake-hook.sh
> @@ -0,0 +1,46 @@
> [...]
> +    # "NIX_OUTPUT_DOC=${!outputDev}/${qtDocPrefix:?}" \
> +    qmakeFlags=( \
> +        "PREFIX=$out" \
> +        "NIX_OUTPUT_OUT=$out" \
> +        "NIX_OUTPUT_DEV=${!outputDev}" \
> +        "NIX_OUTPUT_BIN=${!outputBin}" \
> +        "NIX_OUTPUT_QML=${!outputBin}/${qtQmlPrefix:?}" \
> +        "NIX_OUTPUT_PLUGIN=${!outputBin}/${qtPluginPrefix:?}" \

Yeah I messed up. Can either remove these since they aren't getting used, or put in more work and see if I can update that patch for 6.
