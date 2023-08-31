From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: 6.4.10 -> 6.4.11 (and higher versions) breaks TPMs on some machines
Date: Thu, 31 Aug 2023 19:13:03 +0000
Message-ID: <251967.c1701618779@nixpkgs.nixlore.dev>
In-Reply-To: <251967@nixpkgs.nixlore.dev>
References: <251967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251967#issuecomment-1701618779
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Lyndeno this issue is specifically about unlocking using a TPM. Passphrase unlocking works as usual.

I've traced the issue to `/dev/tpm0` and `/dev/tpmrm0` missing from the system somehow. I do not know why are they missing on the newer kernels while being present on the old. Loading modules with `tpm` in the name doesn't seem to help.
