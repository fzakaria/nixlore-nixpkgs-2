From: "fabianx-ai" <fabianx-ai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add 9p virtfs support on Darwin
Date: Fri, 28 Jan 2022 21:59:23 +0000
Message-ID: <122420.c1024682636@nixpkgs.nixlore.dev>
In-Reply-To: <122420@nixpkgs.nixlore.dev>
References: <122420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122420#issuecomment-1024682636
X-GitHub-Login: fabianx-ai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@willcohen Some feedback:

- 1) I will get a new email for public contributions  -- lol - did not realized it bounced

- 2) XATTR_SIZE: My patch https://github.com/NixOS/nixpkgs/pull/122420#issuecomment-1021605236 was missed ny you - I think with a better comment this is a much better solution and asked for in v2

- 3) mknodat => Let's do a `configure` test that this syscall works => fail if not, then it fails at least at configuration time - e.g. like a little test case

- 4) mknodat => I agree to also do a clear run-time error message if this syscall becomes undefined

- 5) The VFS structures => I changed it that the vfs_co_telldir function is called when in the server. Always in proximity there is a vfs_co_seekdir call using the same function, so if that call is fine, then our vfs_co_telldir is fine as well.

=> We don't need dentry changes.

(Will edit if I see more)

PS: I can maybe work on 3)/4) next week, but if you could give it a go already, would appreciate it.

And agree: We are close!
