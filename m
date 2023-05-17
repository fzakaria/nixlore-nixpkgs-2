From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wpsoffice: don't need wrapGAppsHook nor wrapQtAppsHook & use autoPatchelfIgnoreMissingDeps
Date: Wed, 17 May 2023 03:02:17 +0000
Message-ID: <232244.c1550615780@nixpkgs.nixlore.dev>
In-Reply-To: <232244@nixpkgs.nixlore.dev>
References: <232244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232244#issuecomment-1550615780
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems that the extra dependencies introduced in this PR is caused by the removed `postUnpack` hook. Is the `postUnpack` hook causing any problems? Because if `postUnpack` just works, bothering adding these dependencies might be not necessary.

They are propagated build dependencies  introduced by  wrapGAppsHook and wrapQtAppsHook

Only  `xorg.libXv`  caused by the removed postUnpack, to fix `libpdfbatchcompressionapp.so` we previously removed



[`0293e7f` (#232244)](https://github.com/NixOS/nixpkgs/pull/232244/commits/0293e7f20dee19e0f9a694783f8adf449539d770)
