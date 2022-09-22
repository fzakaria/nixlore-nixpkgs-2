From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: drop -l$NIX_BUILD_CORES
Date: Thu, 22 Sep 2022 17:00:27 +0000
Message-ID: <192447.c1255303855@nixpkgs.nixlore.dev>
In-Reply-To: <192447@nixpkgs.nixlore.dev>
References: <192447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192447#issuecomment-1255303855
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not a fan of this, but OK I hope.  It does solve a real problem with how Hydra.nixos.org builders are set up.

It probably makes things worse for people who want(ed) to combine small and big builds on the same machine "fast", with many cores.  (`--max-jobs $(nproc) --cores $(nproc)`)

After merging this, we could try to rethink some other approach, possibly based on PR https://github.com/NixOS/nixpkgs/pull/184886  Also we might see more real-life feedback in the meantime.
