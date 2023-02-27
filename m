From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.dde-daemon: init at 5.14.122
Date: Mon, 27 Feb 2023 05:42:29 +0000
Message-ID: <217806.rc1118304705@nixpkgs.nixlore.dev>
In-Reply-To: <217806.rc1118006375@nixpkgs.nixlore.dev>
References: <217806@nixpkgs.nixlore.dev> <217806.rc1118006375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217806#discussion_r1118304705
X-GitHub-Login: wineee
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

Verify that the file being run (exe) is consistent with the startup command (firstArgPath)
Failure to pass the verification will result in failure to update `ProcessInfo`
Judging the situation of wrapped exe should be better than return true directly
