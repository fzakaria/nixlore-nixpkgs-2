From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dmd 2.097.2 build broken on 22.05 (x86_64)
Date: Sun, 12 Jun 2022 12:18:26 +0000
Message-ID: <177320.c1153147393@nixpkgs.nixlore.dev>
In-Reply-To: <177320@nixpkgs.nixlore.dev>
References: <177320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177320#issuecomment-1153147393
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just in case this wasn't obvious, bisected failure to the gdb bump e6491be4e39a7dcd1337ba50cccc00a59c8f44aa. [Bisect log here](https://github.com/NixOS/nixpkgs/files/8885745/177320_dmd_bisect.txt).

I also tested the current bump PR #170903 and a local bump to the latest [D 2.100.0](https://dlang.org/changelog/2.100.0.html) but the error persists. Only thing that fixes it is reverting e6491be4e39a7dcd1337ba50cccc00a59c8f44aa.

We should either remove or fix the affected test on our end and inform upstream about this.
