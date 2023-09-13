From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/system-path: Drop default Perl package
Date: Wed, 13 Sep 2023 17:31:59 +0000
Message-ID: <254942.c1718040898@nixpkgs.nixlore.dev>
In-Reply-To: <254942@nixpkgs.nixlore.dev>
References: <254942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254942#issuecomment-1718040898
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What if instead of removing the 3 packages (1 from this PR and 2 others you proposed), we got rid of the entire functionality? It seems pretty pointless to me in general:
- nano would be better served if we had `programs.nano.enable` and adding it in the nano module to the system path (along with creating the nanorc which we already do in that module)
- perl is unlikely to be used by regular users. People who develop and/or use perl directly can still add it
- rsync and strace are both tools I use on a regular basis and tools I'm very dependant on. This doesn't mean that I expect them to be useful for everyone. Someone who is a NixOS user (as opposed to a developer) is very unlikely to find much benefit in them (maybe rsync if they aren't in their X session 100% of the time but again: they can just re-add it)
