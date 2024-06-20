From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nixos/kexec-boot: various improvements
Date: Thu, 20 Jun 2024 05:21:08 +0000
Message-ID: <203415.c2179837751@nixpkgs.nixlore.dev>
In-Reply-To: <203415@nixpkgs.nixlore.dev>
References: <203415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203415#issuecomment-2179837751
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ack, sorry; life intervened once more and I only got back around to this in the past few days.
> 
> @Mic92 can you give any hints on how to reproduce [nix-community/nixos-images@085cc99](https://github.com/nix-community/nixos-images/commit/085cc99ca7d3235c11aed4ec31895a748be91a77) (e.g. instance type, host distro, exactly what configuration was being kexec'd)? I'd like to make sure these changes don't regress anything, but it seems like with e2-micro it fails either way (too little RAM regardless of syscall) and with the default e2-small configuration it succeeds with `--kexec-syscall-auto`. I'd like to keep the syscall change if possible since it's a significant speedup on my test machine but of course I don't want to break anything in the process, even if I haven't yet witnessed any failures myself.

I think newer images on GCP also no longer had the issue. nixos-images now checks for the kernel version and uses `--kexec-syscall-auto` on newer kernels.
