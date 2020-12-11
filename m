From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] autoPatchelfHook: optimize performance; better error handling
Date: Fri, 11 Dec 2020 22:47:27 +0000
Message-ID: <101142.c743466497@nixpkgs.nixlore.dev>
In-Reply-To: <101142@nixpkgs.nixlore.dev>
References: <101142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101142#issuecomment-743466497
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to break when `ldd` is run on non-native binaries (or at least the only change recently to patchelf I saw).

i.e. Native is `x86_64`
Breaks seem to occur with `Intel 80386, version 1 (SYSV)`, `ARM, EABI5 version 1 (GNU/Linux)`, which are all dynamically linked and `ELF 32-bit LSB executable` according to `file`.
