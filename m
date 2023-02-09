From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qt6: fix mkspecs files for qmake
Date: Thu, 09 Feb 2023 14:12:17 +0000
Message-ID: <214943.c1424253122@nixpkgs.nixlore.dev>
In-Reply-To: <214943@nixpkgs.nixlore.dev>
References: <214943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214943#issuecomment-1424253122
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

now using a simpler solution, similar to the qt5 fix
but instead of `command -v` call a custom script `find-qt-tool.sh`
(also there is a logic error in the qt5 fix, `$tool_name.pl` should be resolved first, then `$tool_name`)

`qt6.examples.qtbase.i18n` does not reproduce the bug (surprise!)
`qt6.examples.qtdeclarative.qml-i18n` does reproduce

> 2 packages failed to build

fixed
