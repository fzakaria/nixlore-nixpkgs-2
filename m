From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/initrd-network-ssh: fix with real initrd secrets implementation
Date: Sat, 12 Sep 2020 19:45:42 +0000
Message-ID: <91744.c691536834@nixpkgs.nixlore.dev>
In-Reply-To: <91744@nixpkgs.nixlore.dev>
References: <91744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91744#issuecomment-691536834
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, there are a lot of edge cases here. I think I have fixed it now.

In the test, the bootloader is installed in a VM (using `runInLinuxVM`), therefore the key must be in the store, making it difficult to test some of the more realistic cases. `"${./ssh_host_ed25519_key}"` results in a string (ie. `isString == true`) with a context that references the store path and needs to be removed. Therefore, I moved the `unsafeDiscardStringContext` call to cover both branches of `initrdKeyPath`. This allows the test to work and shouldn't break anyone's config.
