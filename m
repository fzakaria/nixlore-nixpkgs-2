From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/10]_rocm_and_hip:_4.3.1_=E2=86=92_4.5.2?=
Date: Wed, 15 Dec 2021 17:18:49 +0000
Message-ID: <150767.c994999611@nixpkgs.nixlore.dev>
In-Reply-To: <150767@nixpkgs.nixlore.dev>
References: <150767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150767#issuecomment-994999611
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it might be the way we patch `HIP_LIB_PATH` in `hipcc`. You do this nice thing where you build a `hip` derivation that the final `hipamd` derivation points to, while I took a single source view approach by copying the `hip` source into the `hipamd` build tree. One difference between those approaches is the meaning of `$out` in different places.
