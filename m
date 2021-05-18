From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlar: fix darwin build
Date: Tue, 18 May 2021 19:38:50 +0000
Message-ID: <123565.c843491583@nixpkgs.nixlore.dev>
In-Reply-To: <123565@nixpkgs.nixlore.dev>
References: <123565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123565#issuecomment-843491583
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I didn't realize the `-D_FILE_OFFSET_BITS=64` was already part of `$(CC)` in the makefile, which I was overriding. Instead, I'm now using `substituteInPlace` to replace `gcc` with the correct compiler.

I kept the changes that make fuse optional. Might be useful?
