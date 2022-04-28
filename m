From: "jslll135" <jslll135@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geph: init at 4.5.0-beta.1
Date: Thu, 28 Apr 2022 10:21:56 +0000
Message-ID: <169326.rc860725815@nixpkgs.nixlore.dev>
In-Reply-To: <169326.rc860503706@nixpkgs.nixlore.dev>
References: <169326@nixpkgs.nixlore.dev> <169326.rc860503706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169326#discussion_r860725815
X-GitHub-Login: jslll135
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/geph/cargo.patch b/pkgs/applications/networking/geph/cargo.patch
> @@ -0,0 +1,26 @@
> [...]
> ++++ b/Cargo.toml
> +@@ -108,3 +108,6 @@ opt-level=3
> + debug=0
> + lto=true
> + 
> ++[patch.crates-io.conv]
> ++git = 'https://github.com/DanielKeep/rust-conv.git'
> ++rev = '9b7e41a5e1c0508ed58cf41066744d706bba10ed'

I don't really know. There is a dep chain: geph4 -> geph4-aioutils -> dnsclient -> dnssector -> chomp -> conv. Both chomp and conv are not maintained for years. chomp requires conv 0.3.3 with std feature however conv 0.3.3 does not has that feature. I don't know why it builds fine with cargo build but can't resolve the dep with nix-build. So I have to patch it.
