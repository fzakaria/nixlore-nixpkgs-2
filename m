From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python's ctypes broken on macOS Big Sur
Date: Fri, 06 Aug 2021 12:00:17 +0000
Message-ID: <105038.c894210787@nixpkgs.nixlore.dev>
In-Reply-To: <105038@nixpkgs.nixlore.dev>
References: <105038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105038#issuecomment-894210787
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out building Python on an older version of MacOS than where you intend on running it is now a legacy/deprecated approach. The way to create a portable binary (since Python 3.9) is to use MACOSX_DEPLOYMENT_TARGET when running configure:
```sh
# Support the current version of MacOS that you are compiling on, and all the way back to 10.9
./configure MACOSX_DEPLOYMENT_TARGET=10.9
```

If my PR to CPython gets merged, it will support the legacy-approach of building on an older MacOS version than the target such that find_library will start working again on Big Sur. Although only for Python >= 3.9. 

Python 3.8 has gone into security-fix-only mode, and these changes will as a result never be backported to Python 3.8 on the CPython side. That means Python 3.8 currently is in a kind of limbo-state where you can't make a version that is portable across both Catalina and Big Sur (without patching the source code)

I could create a nixpkgs-specific patch for Python 3.8 to make it portable between Catalina and Big Sur if this is of interest. In particular it would fix the issue of find_library returning None on Big Sur.
