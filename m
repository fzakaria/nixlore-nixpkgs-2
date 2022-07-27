From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Detecting Malicious Unicode in Source Code and Pull Requests
Date: Wed, 27 Jul 2022 14:06:30 +0000
Message-ID: <182890.c1196808530@nixpkgs.nixlore.dev>
In-Reply-To: <182890@nixpkgs.nixlore.dev>
References: <182890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182890#issuecomment-1196808530
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> we could run CI checking this but we have much bigger threats IMO.

Yes like people throwing their secrets world readable into the nix store or source code downloads which are only hosted on some peoples server without version control, hashes or https where an attack could just release a new version with lots of code changes and a backdoor.
Also we would need to maintain an allow list because we have at least 6 false positives already.

It would also lack a big part of our code because we fetch most patches from remote with TOFU hashes.

> It'd be interesting if someone could replicate a trojan source style attack with nix since the language might just die when using unescaped bidirectional characters, or even using them properly 🤷

https://github.com/NixOS/nix/issues/5511

I am inclined to just close it as dupe of the linked issue.
