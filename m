From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt6: build qtdoc and some clear up
Date: Mon, 03 Apr 2023 06:29:38 +0000
Message-ID: <223271.rc1155529581@nixpkgs.nixlore.dev>
In-Reply-To: <223271.patch.df8475e78608@nixpkgs.nixlore.dev>
References: <223271@nixpkgs.nixlore.dev> <223271.patch.df8475e78608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223271#discussion_r1155529581
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/hooks/qtbase-setup-hook.sh b/pkgs/development/libraries/qt-6/hooks/qtbase-setup-hook.sh
> @@ -49,6 +49,20 @@ else # Only set up Qt once.
> [...]
> +        # MUST use 'if' because 'qttoolsPathSeen[$]' may be unset.
> +        if [ -n "${qttoolsPathSeen[$1]-}" ]; then return; fi
> +        qttoolsPathSeen[$1]=1
> +        if [ -d "$1/libexec" ]; then
> +            QTTOOLSPATH="${QTTOOLSPATH}${QTTOOLSPATH:+:}$1/libexec"
> +        fi
> +    }
> +    envBuildHostHooks+=(qtToolsHook)

Unsure about whether `BuildHost` is the right platform for this hook, we should double check it with strictDeps on. Also according to https://github.com/NixOS/nixpkgs/blob/6eeee6a7c8c8eaec03d06d9b8cef10599c727806/doc/stdenv/stdenv.chapter.md?plain=1#L1207, we actually should not be using `envBuildHostHooks` directly here (same for the qmake hook).

Apart from this, the implementation looks solid.
