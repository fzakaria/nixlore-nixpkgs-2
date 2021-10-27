From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable SEEK_HOLE in coreutils 9.0
Date: Wed, 27 Oct 2021 19:15:11 +0000
Message-ID: <143208.c953233935@nixpkgs.nixlore.dev>
In-Reply-To: <143208@nixpkgs.nixlore.dev>
References: <143208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143208#issuecomment-953233935
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Followup on the [peertube issue](https://github.com/NixOS/nixpkgs/pull/119110#issuecomment-951121366) I and others investigated further:

If you build the [esbuild_locked derivation in peertube](https://github.com/NixOS/nixpkgs/blob/96b292375bf37c7b37a3b0d1a53fc9a3e41eb323/pkgs/servers/peertube/default.nix#L46) on [top of](https://github.com/mohe2015/nixpkgs/commit/f85c9264e64cf77440ffde1beb646bde614be343) the [buggy staging-next](https://github.com/NixOS/nixpkgs/pull/141684/commits/d33a58f89db902e5c9fa13da6df75a8c676036c5) you should be able to reproducibly get a segfaulting esbuild. If you now do an [arbitrary derivation-hash changing change](https://github.com/mohe2015/nixpkgs/commit/1ade88c887c8196578ed50d8bc5d4f62143051dd) on the esbuild_locked derivation you should (with likely high probability) get a working esbuild.
This shows that the issue seems to be rare (but reproducible). Also if you diff these two build results you will see that lots of data was overwritten with zeros which is the cause of the segfault. This symptom is closely matching with the SEEK_HOLE (holes are filled with zeros) issue in coreutils and reverting that commit in coreutils also fixes the issue with esbuild.
The problem was mostly that not many derivations of esbuild on top of the buggy coreutils exhibit the buggy behaviour so it's hard to investigate.

It's interesting that changing the derivation also usually hides the problem and currently not really known why that happens (reproducibly even)
