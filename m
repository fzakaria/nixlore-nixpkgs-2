From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchNodeModules: init
Date: Sat, 28 Aug 2021 10:30:22 +0000
Message-ID: <128749.c907606892@nixpkgs.nixlore.dev>
In-Reply-To: <128749@nixpkgs.nixlore.dev>
References: <128749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128749#issuecomment-907606892
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To add my 2 cents: I'm currently maintaining https://github.com/mkg20001/nix-node-package which uses the lockfile directly, as in parses it at eval time using builtins.fromJSON and replaces all the http paths in package-lock.json with file:// paths pointing to the nix store

This works great for smaller projects. Not sure about the usability in nixpkgs, as evaluation this way consumes a lot of resources because the lockfile has to be parsed and transformed during eval. It might be interesting with recursive nix.

The approach is quite different but it might be a good inspiration.
