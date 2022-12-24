From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tcb: shadow hardening
Date: Sat, 24 Dec 2022 22:25:27 +0000
Message-ID: <109457.c1364590652@nixpkgs.nixlore.dev>
In-Reply-To: <109457@nixpkgs.nixlore.dev>
References: <109457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109457#issuecomment-1364590652
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As expressed in https://github.com/NixOS/nixpkgs/pull/207547#issuecomment-1364590045, adding the NSS module to LD_LIBRARY_PATH to get glibc to load it into every process is the wrong approach, and NSS lookups via should ns(n)cd most likely should work.

I asked for confirmation in https://github.com/openwall/tcb/issues/14#issuecomment-1364590368.

As for the [draft patch](https://github.com/NixOS/nixpkgs/issues/109457#issuecomment-1339020749), we should probably see how we can use/extend the existing module options to be able to express this, so this can be properly tested in a VM test.
