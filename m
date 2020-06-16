From: "progval" <progval@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc: 3.0.10 -> 3.0.11
Date: Tue, 16 Jun 2020 22:51:52 +0000
Message-ID: <90642.c645051043@nixpkgs.nixlore.dev>
In-Reply-To: <90642@nixpkgs.nixlore.dev>
References: <90642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90642#issuecomment-645051043
X-GitHub-Login: progval
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 2 packages failed to build:
> - obs-ndi
> - tribler

They both fail to be for me too, but for unrelated failures in their dependencies (which also happen on master). For obs-ndi, it's `InstallNDISDK_v4_Linux` which requires some manual install:

```
building '/nix/store/k8vnh3q05vkjghmb1jxx57v36c9qsw40-InstallNDISDK_v4_Linux.tar.gz.drv'...

***
In order to use NDI SDK version 4.5.1, you need to comply with
NewTek's license and download the appropriate Linux tarball from:

  https://ndi.tv/sdk/

Once you have downloaded the file, please use the following command and
re-run the installation:

  $ nix-prefetch-url file://$PWD/InstallNDISDK_v4_Linux.tar.gz

***
```

and for tribler, it's test failures in cheroot.

> what's up with the backslashes in the links?

zsh messed with me, I'll fix them
