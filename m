From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtbase: fix gcc11 support
Date: Wed, 14 Jul 2021 14:02:37 +0000
Message-ID: <130053.rc669645087@nixpkgs.nixlore.dev>
In-Reply-To: <130053.rc669160509@nixpkgs.nixlore.dev>
References: <130053@nixpkgs.nixlore.dev> <130053.rc669160509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130053#discussion_r669645087
X-GitHub-Login: IvarWithoutBones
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

I originally wanted to do that as well, but wasn't sure how to fetch the diff without going through their download form. Thanks for the link! I've commited your suggestion :+1:
