From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: Fix systemd-{cryptenroll,cryptsetup} TPM2 and FIDO2 support (attempt #3)
Date: Tue, 04 Oct 2022 08:37:57 +0000
Message-ID: <189676.c1266600961@nixpkgs.nixlore.dev>
In-Reply-To: <189676@nixpkgs.nixlore.dev>
References: <189676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189676#issuecomment-1266600961
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done! The test won't work in `staging` since #194254 isn't there yet, but it seems to pass on [`cryptenroll-master`](https://github.com/zhaofengli/nixpkgs/commits/cryptenroll-master).

One weird thing though, if I add `os.unlink("/tmp/canokey-file")` before the second boot the test still passes for some reason. However, the cryptenroll functionality does seem to be used. @oxalica
