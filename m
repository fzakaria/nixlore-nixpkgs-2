From: "TredwellGit" <TredwellGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: enable RANDOM_TRUST_BOOTLOADER on >= 5.4
Date: Wed, 23 Mar 2022 02:18:36 +0000
Message-ID: <165355.c1075838429@nixpkgs.nixlore.dev>
In-Reply-To: <165355@nixpkgs.nixlore.dev>
References: <165355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165355#issuecomment-1075838429
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there an option to disable this without recompiling the kernel? As far as I am aware, the kernel already uses this as an entropy source without this being set and this option means that it completely trusts the UEFI random number generator to be not compromised and also be correct which is problematic because it can't be audited. I would actually advocate for the opposite options to be set -- we should explicitly not trust any unauditable random source. And this is not a theoretical concern; for example, there was recently an issue with AMD CPUs where RDRAND always returned 0xFFFFFFFFFFFFFFFF as a random output.
