From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libsForQt5.qttools: Add option for building qdoc
Date: Fri, 09 Aug 2024 10:29:06 +0000
Message-ID: <245379.rc1711220698@nixpkgs.nixlore.dev>
In-Reply-To: <245379.rc1711178755@nixpkgs.nixlore.dev>
References: <245379@nixpkgs.nixlore.dev> <245379.rc1711178755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245379#discussion_r1711220698
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qttools.nix b/pkgs/development/libraries/qt-5/modules/qttools.nix
> @@ -5,6 +5,9 @@
>    qtbase,
>    qtdeclarative,
>    substituteAll,
> +  # clang-based c++ parser for qdoc and lupdate
> +  withClang ? false,

Hmm. I would be against that because Clang also enables https://wiki.qt.io/Lupdate_clang-based_c++_parser as the comment notes… but it looks like that functionality was actually never ported to Qt5.

Does it make sense to nonetheless keep the name the same, for consistency with `qt6.qttools`? Then I'll only adjust the comment to only mention qdoc.

https://github.com/NixOS/nixpkgs/blob/cb9a96f23c491c081b38eab96d22fa958043c9fa/pkgs/development/libraries/qt-6/modules/qttools.nix#L8-L9
