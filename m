From: "Gerschtli" <Gerschtli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nightly rustc needs `libz.so.1` to run
Date: Mon, 31 Aug 2020 16:51:28 +0000
Message-ID: <92946.c683900220@nixpkgs.nixlore.dev>
In-Reply-To: <92946@nixpkgs.nixlore.dev>
References: <92946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92946#issuecomment-683900220
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you, that solved it for me. Maybe I get it fixed, will look into it.

For a more robust version of your workaround, see here:
```
export LD_LIBRARY_PATH="$(nix eval --raw nixpkgs.zlib)/lib${LD_LIBRARY_PATH:+:}${LD_LIBRARY_PATH}"
```
