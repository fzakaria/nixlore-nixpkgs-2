From: "tarik02" <tarik02@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add 9p virtfs support on Darwin
Date: Sat, 22 May 2021 08:50:21 +0000
Message-ID: <122420.c846377016@nixpkgs.nixlore.dev>
In-Reply-To: <122420@nixpkgs.nixlore.dev>
References: <122420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122420#issuecomment-846377016
X-GitHub-Login: tarik02
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AkihiroSuda Also, I have proof of concept port of virtfs-proxy-helper (it runs in a separate process instead of QEMU). The difference between using virtfs-proxy-helper and just QEMU is that all file operations are running in a separate process which is running by root. This allows doing better with file permissions and things like that.

I will prepare that patch set later, maybe it will be useful.

And there's one more thing I want to about. I think we need to set up UID and GID mapping between host and guest systems, so files will have right owner on host and guest. This is much easier to do in the helper.
