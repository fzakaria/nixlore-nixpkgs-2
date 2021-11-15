From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bsdiff: security and bug fixes
Date: Mon, 15 Nov 2021 11:40:25 +0000
Message-ID: <145955.c968825155@nixpkgs.nixlore.dev>
In-Reply-To: <145955@nixpkgs.nixlore.dev>
References: <145955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145955#issuecomment-968825155
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it looks like the problem on Darwin was that the patch `31-bug-632585-mmap-dst-file-instead-of-malloc-read-it.patch` used a mmap feature that isn't available on Darwin. I tried to keep the other patches, but they seem to depend on each other. I've tested 4d57666 on x86_64-linux and aarch64-linux, but not on Darwin as I don't have access to a Darwin machine
