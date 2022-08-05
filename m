From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nerd-dictation: init at unstable-2022-07-12
Date: Fri, 05 Aug 2022 18:10:39 +0000
Message-ID: <185148.rc939055385@nixpkgs.nixlore.dev>
In-Reply-To: <185148.patch.809e8885400b@nixpkgs.nixlore.dev>
References: <185148@nixpkgs.nixlore.dev> <185148.patch.809e8885400b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185148#discussion_r939055385
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vosk-python/fix-paths.patch b/pkgs/development/python-modules/vosk-python/fix-paths.patch
> @@ -0,0 +1,64 @@
> [...]
> +-            os.add_dll_directory(dlldir)
> +-        return _ffi.dlopen(os.path.join(dlldir, "libvosk.dll"))
> +-    elif sys.platform == 'linux':
> +-        return _ffi.dlopen(os.path.join(dlldir, "libvosk.so"))
> +-    elif sys.platform == 'darwin':
> +-        return _ffi.dlopen(os.path.join(dlldir, "libvosk.dyld"))
> ++    if sys.platform == 'linux':
> ++        return _ffi.dlopen("@vosk_api@/lib/libvosk.so")

Then we should set meta.platforms to linux.
