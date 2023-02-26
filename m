From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.dde-daemon: init at 5.14.122
Date: Sun, 26 Feb 2023 02:07:14 +0000
Message-ID: <217806.rc1118006375@nixpkgs.nixlore.dev>
In-Reply-To: <217806.patch.9ee68d484a44@nixpkgs.nixlore.dev>
References: <217806@nixpkgs.nixlore.dev> <217806.patch.9ee68d484a44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217806#discussion_r1118006375
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/go-package/dde-daemon/0001-fix-wrapped-name-for-verifyExe.patch b/pkgs/desktops/deepin/go-package/dde-daemon/0001-fix-wrapped-name-for-verifyExe.patch
> @@ -0,0 +1,30 @@
> [...]
> + 	logger.Debugf("firstArgPath: %q", firstArgPath)
> ++	if exe == firstArgPath {
> ++		return true
> ++	}
> ++	if strings.HasSuffix(exe, "wrapped") {
> ++		exeBase := filepath.Base(exe)
> ++		exe = exe[0:len(exe)-len(exeBase)] + exeBase[1:len(exeBase)-8]
> ++	}

So what does `verifyExe` actually do? Can we just return true whatever.
