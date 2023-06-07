From: "nathanscully" <nathanscully@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Shopify-cli 3.x
Date: Wed, 07 Jun 2023 13:23:10 +0000
Message-ID: <215520.c1580815108@nixpkgs.nixlore.dev>
In-Reply-To: <215520@nixpkgs.nixlore.dev>
References: <215520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215520#issuecomment-1580815108
X-GitHub-Login: nathanscully
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started repackaging it but the realised that nodePackages already includes @shopify/cli. It was added end of April here: https://github.com/NixOS/nixpkgs/pull/228894 

You can run it now using:  `nix shell nixpkgs#nodePackages."@shopify/cli"`

The current version of [shopify-cli in nixpkgs ](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/web/shopify-cli/default.nix#L28) is officially EOL: https://shopify.dev/changelog/cli-2-x-is-deprecated 

So 3 potential options for the existing package:
1. Deprecate and remove it. Update the top level alias to instruct users to install it via nodePackages. 
2. Update the current package to depend on the node version, and essentially duplicate the nodePackage one
3. Rename the current package to shopify-cli-2 to indicate its version 2. But given its EOL seems not the best approach.

My recommendation would be 1 (remove it) as the current version is not supported. However discoverability seems harder. Using both the web and CLI search for shopify the nodePackage one does not appear. I can see other packages, e.g. `nodePackages.eslint` if I search for `eslint`. Is it something with the @ symbol that impacts the search?

CC @onny who is listed as a maintainer for input.
