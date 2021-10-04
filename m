From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: i686-linux bash segfaults in QEMU VM on x86_64 host
Date: Mon, 04 Oct 2021 20:24:51 +0000
Message-ID: <133608.c933828300@nixpkgs.nixlore.dev>
In-Reply-To: <133608@nixpkgs.nixlore.dev>
References: <133608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133608#issuecomment-933828300
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using NixOS host with 5.10.69 now, and reverting glibc 2.32 -> 2.33 fixed an i686 test.  That revert was _both_ for qemu and the test itself.  Maybe the first was the key; qemu even needed patching to build after glibc update (04be5ced7e).
