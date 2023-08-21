From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Apptainer is missing the /var/lib/apptainer/mnt/session directory
Date: Mon, 21 Aug 2023 19:17:40 +0000
Message-ID: <250581.c1686897723@nixpkgs.nixlore.dev>
In-Reply-To: <250581@nixpkgs.nixlore.dev>
References: <250581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250581#issuecomment-1686897723
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. The NixOS module `programs.singularity` provides those top-level directories.

2. I discussed with one of the main Apptainer developer in https://github.com/apptainer/apptainer/issues/1283 . He think it should be easy to specify a directory that will always exist at build time.

   Regalding this, I'm considering the possibility to put those dilectories under the derivation store path. Not sure if there would be potential problem using a store path as a mount point, but it seems to work without problem.
