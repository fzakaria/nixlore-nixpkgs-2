From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] dafny: 2.3.0 -> 3.7.3
Date: Wed, 10 Aug 2022 07:59:13 +0000
Message-ID: <185327.c1210304559@nixpkgs.nixlore.dev>
In-Reply-To: <185327@nixpkgs.nixlore.dev>
References: <185327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185327#issuecomment-1210304559
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, just nix-review'd my patch, and it breaks at least 13 packages, because it tries to restore tools that are not in the generated dependencies. I am not sure which path is best. Updating all the 13 packages to support the unified workflow that includes tools in the dependencies, or add a flag that toggles the usage of tools.

And, if we go the flag way, should it be on by default, or off. Meaning, do I need to add the flag to dafny to make it work, or to all the 13 packages to hint that I did not take the time to fix them ?
