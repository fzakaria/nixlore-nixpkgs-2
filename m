From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add all Iosevka build plans, including Aile, Etoile, and Sparkle
Date: Thu, 01 Oct 2020 20:14:07 +0000
Message-ID: <98489.c702372382@nixpkgs.nixlore.dev>
In-Reply-To: <98489@nixpkgs.nixlore.dev>
References: <98489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98489#issuecomment-702372382
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see two separate questions here:
1. Should the variants all live as top-level packages, or should it be `iosevka.default`, `iosevka.aile`, etc. The awkward one is the default Iosevka one. Another option is leaving that as top-level `iosevka`, and then having a `iosevkaVariants` attrset containing all the other ones.
2. Should the variants be hardcoded or dynamically generated? I would classify even using an update script to generate the variants as hard-coded. Dynamically generating would be passing the TOML in some way in nix code in order to define the iosevka attrset.
