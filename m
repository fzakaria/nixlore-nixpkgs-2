From: "VanCoding" <VanCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: insync-v3 server doesn't seem to start
Date: Mon, 31 Jan 2022 10:11:43 +0000
Message-ID: <139728.c1025573243@nixpkgs.nixlore.dev>
In-Reply-To: <139728@nixpkgs.nixlore.dev>
References: <139728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139728#issuecomment-1025573243
X-GitHub-Login: VanCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've noticed this as well a while ago, and even figured out what the issue was, but was too lazy to report it until now. Sorry about that.

When you run `insync start --no-daemon` it should tell you why it can't start. In my case it had some issues harfbuzz, which most likely comes from the upgrate to version 3 [here](https://github.com/NixOS/nixpkgs/commit/b4d7056b9436b31d6713048bd4c40fd9b1658046).

Harfbuzz removed some functions that were not officially documented, but are used by qt webview, which is why it fails.
I think this is going to be fixed automatically at some point with either an insync update or an update of qt webview in nixpkgs.

But until then, your best bet is to use insync from an older nixpkgs commit.
It might even be a better idea to completely remove insync from nixpkgs and providing it as a flake, that has a working nixpkgs version pinned to it.
