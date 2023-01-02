From: "NiklasGollenstede" <NiklasGollenstede@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.builder: init
Date: Mon, 02 Jan 2023 15:08:07 +0000
Message-ID: <206951.c1369020601@nixpkgs.nixlore.dev>
In-Reply-To: <206951@nixpkgs.nixlore.dev>
References: <206951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206951#issuecomment-1369020601
X-GitHub-Login: NiklasGollenstede
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a few thoughts when I read the new manual entry:

* The manual entry says that port 22 needs to be free on the host, which I think it true in the current implementation. But it should work to set `virtualisation.forwardPorts.*.host.address` to `127.0.0.42` (any address starting with `127.` (or maybe even a single IPv6?)) and use that address in the builder spec. Any other address (including `localhost` and any external interfaces) would have port 22 available for other SSH things.

* If qemu ist started with serial on the local terminal (which I am not sure if it is a good idea here) one might as well auto-login for debugging purposes (otherwise the TTY is kinda pointless): `services.getty.autologinUser = "root"`.
Also, with the TTY open, `ctrl-a + x` immediately kills the VM.

* And since I read the term bikeshedding above: `darwin.builder` does not at all imply that it builds NixOS things, only that it is a builder that has something to do with darwin/MacOS
