From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: add new builder for PHP projects
Date: Tue, 13 Jun 2023 14:21:43 +0000
Message-ID: <225401.c1589417164@nixpkgs.nixlore.dev>
In-Reply-To: <225401@nixpkgs.nixlore.dev>
References: <225401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225401#issuecomment-1589417164
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A small curiosity. With Kbin, it does not ship in its `composer.json` a name or description attribute. [Following the composer schema](https://getcomposer.org/doc/04-schema.md#name) this is not required to be included when you have a `type: "project"`. But running this builder, it does require these, as well as proper semantic versioning for the version at the package level.

Would this be an oversight, or a design limitation with `composer.json`'s schema compared what this builder requires? If possible, we could populate these with `pname` and `meta.description` from nix if they dont exist. Not sure what to do with the semver requirement for `version`. Currently I'm doing `0.0.1-b20230613` for the version attribute, then manually set the commit hash to `rev` inside `src`.
