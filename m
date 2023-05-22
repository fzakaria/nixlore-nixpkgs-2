From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `syncthing-init` broke suddenly because failure to connect to 127.0.0.1:8483
Date: Mon, 22 May 2023 08:26:53 +0000
Message-ID: <232679.c1556770616@nixpkgs.nixlore.dev>
In-Reply-To: <232679@nixpkgs.nixlore.dev>
References: <232679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232679#issuecomment-1556770616
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I vote we revert https://github.com/NixOS/nixpkgs/pull/226088 for now as it's not clear how to resolve this without breaking anyone's setup and that PR's changes seem unnecessary anyway (simply adding `freeformType`s to existing options should be fine). Arguably my "fix" in https://github.com/NixOS/nixpkgs/pull/232439/files#diff-fd4c91fd302760b673b3e9b6c8d3474f0ae371005b6be1baff552d0aa7ffe223L612-R616 was also not well thought out.

> did you try to simply set `services.syncthing.services = {};`

Assuming you mean `settings`, that will just get merged with the other settings and be a no-op.
