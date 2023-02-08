From: "bjorn" <bjorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] qtcreator: 5.0.3 -> 9.0.1
Date: Wed, 08 Feb 2023 11:29:52 +0000
Message-ID: <189504.c1422446969@nixpkgs.nixlore.dev>
In-Reply-To: <189504@nixpkgs.nixlore.dev>
References: <189504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189504#issuecomment-1422446969
X-GitHub-Login: bjorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@milahu Unfortunately, I have no idea why I was getting that error, but I definitely tried to get `libxkbcommon` in there manually, so it must have been something else. Also, I tried using `nix develop` on Fedora now to enter the development environment and am not running into that problem now. :-S

But I was somewhat reluctant to even mention it because I was afraid you'd try to help me with it. ;-) Unfortunately, even when this works now, I'm just running into the next problem, at linking time:
```
[ 98%] Building CXX object CMakeFiles/Notes.dir/Notes_autogen/UVLADIE3JM/qrc_styles.cpp.o
[100%] Linking CXX executable notes
/nix/store/r2b9k28c6aghczpqfvh71y9xavm7rr68-binutils-2.39/bin/ld: warning: libdl.so.2, needed by /nix/store/72wr6baiks8b500xz0dw6485dgxmbmvs-qtbase-6.4.2/lib/libQt6Network.so.6.4.2, not found (try using -rpath or -rpath-link)
/nix/store/r2b9k28c6aghczpqfvh71y9xavm7rr68-binutils-2.39/bin/ld: warning: libgssapi_krb5.so.2, needed by /nix/store/72wr6baiks8b500xz0dw6485dgxmbmvs-qtbase-6.4.2/lib/libQt6Network.so.6.4.2, not found (try using -rpath or -rpath-link)
/nix/store/r2b9k28c6aghczpqfvh71y9xavm7rr68-binutils-2.39/bin/ld: warning: libbrotlidec.so.1, needed by /nix/store/72wr6baiks8b500xz0dw6485dgxmbmvs-qtbase-6.4.2/lib/libQt6Network.so.6.4.2, not found (try using -rpath or -rpath-link)
... (followed by hundreds "undefined reference" errors as expected)
```
And I do not know what I'd need to do to "try using -rpath or -rpath-link".
