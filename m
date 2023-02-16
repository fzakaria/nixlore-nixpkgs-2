From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qt6: fix mkspecs files for qmake
Date: Thu, 16 Feb 2023 07:08:08 +0000
Message-ID: <214943.rc1108086395@nixpkgs.nixlore.dev>
In-Reply-To: <214943.rc1103821226@nixpkgs.nixlore.dev>
References: <214943@nixpkgs.nixlore.dev> <214943.rc1103821226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214943#discussion_r1108086395
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/patches/qtbase-qmake-qt-prepare-tool-find-qt-tool.sh b/pkgs/development/libraries/qt-6/patches/qtbase-qmake-qt-prepare-tool-find-qt-tool.sh
> @@ -0,0 +1,70 @@
> [...]
> +  log() { :; }
> +fi
> +
> +# test: tool was not found
> +#log "not found"; exit
> +
> +# example: some-tool.pl -> QMAKE_SOME_TOOL_PL
> +tool_cmd_env=QMAKE_$(echo $tool_name | tr '[:lower:]-.' '[:upper:]__')

slashes are now replaced with _
