From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtbase: fix gcc11 support
Date: Tue, 13 Jul 2021 22:49:29 +0000
Message-ID: <130053.rc669160509@nixpkgs.nixlore.dev>
In-Reply-To: <130053@nixpkgs.nixlore.dev>
References: <130053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130053#discussion_r669160509
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.15/qtbase.patch.d/0014-qtbase-gcc11-fix.patch b/pkgs/development/libraries/qt-5/5.15/qtbase.patch.d/0014-qtbase-gcc11-fix.patch
> @@ -0,0 +1,15 @@
> [...]
> +@@ -256,8 +256,8 @@
> + class ThreadEngineStarter<void> : public ThreadEngineStarterBase<void>
> + {
> + public:
> +-    ThreadEngineStarter<void>(ThreadEngine<void> *_threadEngine)
> +-    :ThreadEngineStarterBase<void>(_threadEngine) {}
> ++    ThreadEngineStarter(ThreadEngine<void> *_threadEngine)
> ++        : ThreadEngineStarterBase<void>(_threadEngine) {}

Can we fetchpatch https://codereview.qt-project.org/gitweb?p=qt/qtbase.git;a=patch;h=049e14870c13235cd066758f29c42dc96c1ccdf8 instead?
