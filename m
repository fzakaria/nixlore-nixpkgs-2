From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] mozc: init at unstable-2024-02-09, fcitx5-mozc: 2.26.4220.102 -> unstable-2024-02-09
Date: Mon, 11 Sep 2023 14:03:39 +0000
Message-ID: <251706.c1713956216@nixpkgs.nixlore.dev>
In-Reply-To: <251706@nixpkgs.nixlore.dev>
References: <251706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251706#issuecomment-1713956216
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@h7x4
Thanks for testing!

Okay, I think this *should* do it now. 

The repo depends on some system libraries (`qt`, etc.), which causes them to be pulled into the fixed derivation. I think this is why the hash kept on changing on every rebase (because they're not byte-to-byte reproducible?). Those dependencies can be retrieved without accessing the internet anyways, so there was no need to store it in the fixed derivation in the first place.

Rebased `master` a few times and the dependency hash seems stable now.
