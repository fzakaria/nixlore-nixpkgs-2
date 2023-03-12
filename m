From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] systemd: 252.5 -> 253
Date: Sun, 12 Mar 2023 15:31:51 +0000
Message-ID: <216826.c1465228824@nixpkgs.nixlore.dev>
In-Reply-To: <216826@nixpkgs.nixlore.dev>
References: <216826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216826#issuecomment-1465228824
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the `/tmp/.keep` fix is fine. However, this currently fails to cross compile because the new `ukify` python script in the output refers to the build platform's `python` (see: `disallowedReferences` in `systemd/default.nix`). I would prefer to keep the `ukify` script if we can, but I'm not sure what the cleanest way would be to have it use the host platform's `python`. Also, it needs the `pefile` python package included.
