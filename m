From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octoprint.python.pkgs.costestimate: 3.3.0 -> 3.4.0
Date: Tue, 21 Dec 2021 16:41:16 +0000
Message-ID: <150662.c998930131@nixpkgs.nixlore.dev>
In-Reply-To: <150662@nixpkgs.nixlore.dev>
References: <150662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150662#issuecomment-998930131
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR currently does not fulfil the requiremenents of `CONTRIBUTING.md`.
- The attribute name is invalid, try `nix-build -A <attribute>`, won't. work. The correct attribute is `octoprint.python.pkgs.costestimate`, which you can easily see when browsing the Git history.

Also celery was bumped to 5.2.0 mid november (see d45b0b0f05cd04f00c4f18b0ae3d44492c2a3992), which is when it started requiring `click>=8.0`. As it is, unless OctoPrint itself does not support `click>=8.0`, we'd need to downgrade celery via `packageOverrides`.
