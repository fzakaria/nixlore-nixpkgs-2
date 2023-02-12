From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qt6: fix mkspecs files for qmake
Date: Sun, 12 Feb 2023 15:19:44 +0000
Message-ID: <214943.rc1103821226@nixpkgs.nixlore.dev>
In-Reply-To: <214943.patch.fed8b1b6ae54@nixpkgs.nixlore.dev>
References: <214943@nixpkgs.nixlore.dev> <214943.patch.fed8b1b6ae54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214943#discussion_r1103821226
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

slashes are not handled, so we cannot override `some/tool.py` with `SOME_TOOL_PY=/other/path/to/tool.py`

probably not needed ...

i didnt check, but all the calls to `qtPrepareTool` and `qtPrepareLibexecTool` in `*/mkspecs/features/*` should have a simple basename as the first parameter = tool_name
