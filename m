From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt6: build qtdoc and some clear up
Date: Thu, 30 Mar 2023 13:07:19 +0000
Message-ID: <223271.rc1153238593@nixpkgs.nixlore.dev>
In-Reply-To: <223271.patch.df8475e78608@nixpkgs.nixlore.dev>
References: <223271@nixpkgs.nixlore.dev> <223271.patch.df8475e78608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223271#discussion_r1153238593
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/hooks/qtbase-setup-hook.sh b/pkgs/development/libraries/qt-6/hooks/qtbase-setup-hook.sh
> @@ -46,6 +46,10 @@ else # Only set up Qt once.
>              QMAKEMODULES="${QMAKEMODULES}${QMAKEMODULES:+:}/mkspecs"
>              QMAKEPATH="${QMAKEPATH}${QMAKEPATH:+:}$1"
>          fi
> +
> +        if [ -d "$1/libexec" ]; then
> +            PATH="${PATH}${PATH:+:}$1/libexec"
> +        fi

Add this logic to a new hook, (maybe named qtToolsHook), and append the path found to `QTTOOLSPATH` as we do with `QMAKEPATH`. After all this has nothing to do with qmake and simply does not belong here.
