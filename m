From: "O8888" <O8888@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fcitx5-with-addons: fix not found liblua.so
Date: Tue, 06 Dec 2022 15:43:05 +0000
Message-ID: <204642.c1339573892@nixpkgs.nixlore.dev>
In-Reply-To: <204642@nixpkgs.nixlore.dev>
References: <204642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204642#issuecomment-1339573892
X-GitHub-Login: O8888
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i attempt to patch the libluaaddonloader.so, but it seems that it's not work
```nix
postFixup = ''
   patchelf $out/lib/fcitx5/libluaaddonloader.so \
        --add-rpath ${makeLibraryPath [lua]}
'';
```
