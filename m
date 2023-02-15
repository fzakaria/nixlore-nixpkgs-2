From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodePackages binaries fail because of DOS line endings
Date: Wed, 15 Feb 2023 19:58:57 +0000
Message-ID: <216306.c1431946430@nixpkgs.nixlore.dev>
In-Reply-To: <216306@nixpkgs.nixlore.dev>
References: <216306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216306#issuecomment-1431946430
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if this was a regression from me making node2nix manually handle bin stuff instead of letting npm (not) handle it

I can maybe make a quick patch to node2nix's node-env to dos2unix all bin scripts with shebangs in a line right after this one:

https://github.com/svanderburg/node2nix/blob/315e1b85a6761152f57a41ccea5e2570981ec670/nix/node-env.nix#L537
