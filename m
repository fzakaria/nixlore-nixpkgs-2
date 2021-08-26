From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/squid: statically validate config using 'squid -k parse'
Date: Thu, 26 Aug 2021 12:52:09 +0000
Message-ID: <132058.c906380397@nixpkgs.nixlore.dev>
In-Reply-To: <132058@nixpkgs.nixlore.dev>
References: <132058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132058#issuecomment-906380397
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, @symphorien @Mic92. Did an extra commit (squashable) that adds `configFile`, including an assertion that allows the use of either `configFile` or `configText`, not both. That is extensibility enough for me at least. I can work with custom validations of the config as long as I have a place I can refer to the final/validated config file.

IMHO: `configText` is now redundant and can be removed, but that would require rename.nix and possibly rl-note. Let me know if you think I should remove it here or just leave it in with the assertion.
