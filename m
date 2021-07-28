From: "VergeDX" <VergeDX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtscrcpy: init at 1.7.0
Date: Wed, 28 Jul 2021 14:13:11 +0000
Message-ID: <131674.c888343553@nixpkgs.nixlore.dev>
In-Reply-To: <131674@nixpkgs.nixlore.dev>
References: <131674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131674#issuecomment-888343553
X-GitHub-Login: VergeDX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 @musfay 

Wrap and gives it env variable is not working, because it set the `QTSCRCPY_ADB_PATH` at bootstrap.
I also found an issue with this annoying feature: [https://github.com/barry-ran/QtScrcpy/issues/287](https://github.com/barry-ran/QtScrcpy/issues/287).
And here is the related source code: [https://github.com/barry-ran/QtScrcpy/search?q=QTSCRCPY_ADB_PATH](https://github.com/barry-ran/QtScrcpy/search?q=QTSCRCPY_ADB_PATH).

The author suggests modifying the config file [https://github.com/barry-ran/QtScrcpy/blob/master/config/config.ini#L17](https://github.com/barry-ran/QtScrcpy/blob/master/config/config.ini#L17) to specify ADB path, but AUR’s approach is just to replace the hardcoded path: [https://aur.archlinux.org/cgit/aur.git/tree/path-fix.patch?h=qtscrcpy](https://aur.archlinux.org/cgit/aur.git/tree/path-fix.patch?h=qtscrcpy).

And seems we should also make a nix module to deal with the config file...
