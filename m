From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [22.05] libbpf 0.7.0 -> 0.8.1, bpftrace: 0.14.1 -> 0.15.0
Date: Tue, 27 Sep 2022 01:14:53 +0000
Message-ID: <193118.rc980637965@nixpkgs.nixlore.dev>
In-Reply-To: <193118.patch.ea94201a0c9c@nixpkgs.nixlore.dev>
References: <193118@nixpkgs.nixlore.dev> <193118.patch.ea94201a0c9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193118#discussion_r980637965
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/libbpf/default.nix b/pkgs/os-specific/linux/libbpf/default.nix
> @@ -1,6 +1,5 @@
>  { fetchFromGitHub
> -, fetchpatch
> -, libelf
> +, elfutils

I'm not sure what the policy is with backports: If you just want to unbreak 32 bit kernels this is the only line you need (-libelf +elfutils + same below in buildInputs)

That being said this version has been tested more and impact is minimal, so I'm happy either way
