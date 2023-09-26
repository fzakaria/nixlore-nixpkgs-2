From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsStatic.yajl
Date: Tue, 26 Sep 2023 15:22:31 +0000
Message-ID: <257241.c1735769768@nixpkgs.nixlore.dev>
In-Reply-To: <257241@nixpkgs.nixlore.dev>
References: <257241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257241#issuecomment-1735769768
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, I don't think cmake has a universal `--disable-shared`. There's a `BUILD_SHARED_LIBS` variable, but the CmakeLists.txt has to handle that with `if (BUILD_SHARED_LIBS) ...`. I gave a quick look at the file and it seems to be hardcoded, so no, it needs to be patched.
