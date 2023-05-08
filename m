From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nixos/kexec-boot: various improvements
Date: Mon, 08 May 2023 05:33:58 +0000
Message-ID: <203415.c1537778896@nixpkgs.nixlore.dev>
In-Reply-To: <203415@nixpkgs.nixlore.dev>
References: <203415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203415#issuecomment-1537778896
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ack, sorry; life intervened once more and I only got back around to this in the past few days.

@Mic92 can you give any hints on how to reproduce https://github.com/nix-community/nixos-images/commit/085cc99ca7d3235c11aed4ec31895a748be91a77 (e.g. instance type, host distro, exactly what configuration was being kexec'd)? I'd like to make sure these changes don't regress anything, but it seems like with e2-micro it fails either way (too little RAM regardless of syscall) and with the default e2-small configuration it succeeds with `--kexec-syscall-auto`. I'd like to keep the syscall change if possible since it's a significant speedup on my test machine but of course I don't want to break anything in the process, even if I haven't yet witnessed any failures myself.
