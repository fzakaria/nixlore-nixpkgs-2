From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mp4v2: 4.1.3 -> 4.1.5
Date: Sat, 12 Dec 2020 09:12:10 +0000
Message-ID: <106719.c743727875@nixpkgs.nixlore.dev>
In-Reply-To: <106719@nixpkgs.nixlore.dev>
References: <106719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106719#issuecomment-743727875
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packages have trouble finding dev files (`ERROR:root:Unmet dependency: Could not find libmp4, libmp4v2 or the libmp4v2 development headers.`.

Since you are at it - please, try to add split outputs to the package:
```
outputs = [ "bin" "dev" "out" "doc" ];
```
and see what sticks(populates).

At least from https://packages.debian.org/stretch/amd64/libmp4v2-dev/download it seems that `dev` output is there.
