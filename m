From: "rb2k" <rb2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bash-completion: can't be unpacked/built on macOS because of filenames
Date: Sat, 02 Jan 2021 22:39:53 +0000
Message-ID: <107768.c753538892@nixpkgs.nixlore.dev>
In-Reply-To: <107768@nixpkgs.nixlore.dev>
References: <107768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107768#issuecomment-753538892
X-GitHub-Login: rb2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macOS, both tarballs extract fine (pax and non-pax). It seems like the biggest issue is indeed the case mismatches some incompatibility with the github generated zip and nix-prefetch 

Errors:
```
nix-prefetch-url --unpack https://github.com/scop/bash-completion/archive/2.11.zip
```

No errors:
```
nix-prefetch-url --unpack https://github.com/scop/bash-completion/archive/2.11.tar.gz
```

No errors:
```
nix-prefetch-url --unpack https://github.com/scop/bash-completion/releases/download/2.11/bash-completion-2.11-pax.tar.xz
```

But still different hashes on different OSes (event between pax and non pax tar gz)
