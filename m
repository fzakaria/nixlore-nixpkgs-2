From: "CajuM" <CajuM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Waydroid module needs ashmem
Date: Sun, 24 Sep 2023 17:36:39 +0000
Message-ID: <250302.c1732627184@nixpkgs.nixlore.dev>
In-Reply-To: <250302@nixpkgs.nixlore.dev>
References: <250302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250302#issuecomment-1732627184
X-GitHub-Login: CajuM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RossComputerGuy there seems to be something weird about nixos-apple-silicon's kernel. It does not parse `extraStructuredConfig`. But it does use `extraConfig` https://github.com/tpwrules/nixos-apple-silicon/blob/main/apple-silicon-support/packages/linux-asahi/default.nix#L41-L42. Concerning ASHMEM, I think we can remove the check and replace it with MEMFD_CREATE. That may be a bit paranoid because it's enabled by default on all NixOS kernels newer than v4.18
