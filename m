From: "peperunas" <peperunas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome: mount /etc in the sandbox
Date: Mon, 04 Apr 2022 19:48:35 +0000
Message-ID: <138562.c1087947444@nixpkgs.nixlore.dev>
In-Reply-To: <138562@nixpkgs.nixlore.dev>
References: <138562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138562#issuecomment-1087947444
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj I think this is "cleaner" than just mounting the entire `/etc` directory, even though `/etc` should not contain secrets of any kind (if we want to follow best practices).

I would say that the biggest downside, but easily fixable, is that if the upstream package is going to access more files, the nixos module has to be updated every time to avoid breakages.
