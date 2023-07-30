From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `aarch64-linux` bootstrap failure on `patchelf`: undefined reference to `__aarch64_ldadd4_acq_rel'
Date: Sun, 30 Jul 2023 06:30:31 +0000
Message-ID: <246147.c1657057279@nixpkgs.nixlore.dev>
In-Reply-To: <246147@nixpkgs.nixlore.dev>
References: <246147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246147#issuecomment-1657057279
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The mysterious part is that community builders do not seem to fail to build on `staging-next` while `hydra` does fail.

As if the library path lookup orders are different between the two.

Could it be that `nixpkgs` (or `gcc`) is using something filesystem-dependent to construct library search order?
