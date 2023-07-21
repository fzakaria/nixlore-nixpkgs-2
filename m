From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python.pipInstallHook: avoid producing wrong direct_url.json file
Date: Fri, 21 Jul 2023 08:49:09 +0000
Message-ID: <232414.c1645234439@nixpkgs.nixlore.dev>
In-Reply-To: <232414@nixpkgs.nixlore.dev>
References: <232414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232414#issuecomment-1645234439
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should take a step back here and look at what the problem is that we're trying to solve.

[PEP 610](https://peps.python.org/pep-0610/) describes how frontends should create a `direct_url.json` file when installing wheels. This file is causing trouble for us, because it can contain references we don't like. These references aren't really used, they're for provenance. We care about provenance, but provenance is already part of our Nix expressions. So, for as far I can tell, we may as well delete these files.

The *only* case we're interested in them, is for [PEP 662 editable installations](https://peps.python.org/pep-0662/). But that's only when using the phase specific for editable installations. For regular installations, we can still delete the file.

Thus, I suggest we always remove the file from the `dist-info` folder.
