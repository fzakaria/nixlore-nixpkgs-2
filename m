From: "The-Compiler" <The-Compiler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: downgrade Qt to 5.14
Date: Mon, 05 Oct 2020 09:45:42 +0000
Message-ID: <99456.c703523943@nixpkgs.nixlore.dev>
In-Reply-To: <99456@nixpkgs.nixlore.dev>
References: <99456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99456#issuecomment-703523943
X-GitHub-Login: The-Compiler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW other than the session support, I think all of those issues are either fixed in Qt 5.15.1 (or .2), or just not relevant outside of qutebrowser development. The only other remaining issue with Qt 5.15.1 are [renderer process crashes](https://bugreports.qt.io/browse/QTBUG-86752) which can be fixed by backporting this patch: [[Backport] Fix for bug 1071327 (Icf418990) · Gerrit Code Review](https://codereview.qt-project.org/c/qt/qtwebengine-chromium/+/315691)

As for the session support, the choice is between being able to fully restore sessions or having security patches:

- Qt 5.14.2: Based on Chromium 85.0.4183.83 (~2019-10-10) with security patches up to 80.0.3987.132 (2020-03-03)
- Qt 5.15.1: Based on Chromium 80.0.3987.163 (2020-04-02) with security patches up to 85.0.4183.83 (2020-08-25)

IMHO, for a web browser, lagging behind more than absolutely necessary with security patches is a bigger problem than not getting back-/forward history after restoring sessions.
