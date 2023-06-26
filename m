From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qalculate-qt pulls in a lot of run-time dependencies
Date: Mon, 26 Jun 2023 15:53:43 +0000
Message-ID: <239487.c1607764277@nixpkgs.nixlore.dev>
In-Reply-To: <239487@nixpkgs.nixlore.dev>
References: <239487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239487#issuecomment-1607764277
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But not sure if there is a package need qttools (qt plugin `libqquickwidget.so`) as runtime dependency

I checked all packages that depends on qttools, and found that most if not all of them have a runtime reference on qttools due to it being in `QT_PLUGIN_PATH`. So this problem is actually widespread, we can have the workaround in https://github.com/NixOS/nixpkgs/pull/239781 for now.
