From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: disallow relative paths
Date: Wed, 02 Nov 2022 09:18:16 +0000
Message-ID: <199077.r1164792350@nixpkgs.nixlore.dev>
In-Reply-To: <199077@nixpkgs.nixlore.dev>
References: <199077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199077#pullrequestreview-1164792350
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This would break the configuration given in the example for `folders` (and presumably used by many people), where the name of the attribute is the full absolute path.

Maybe we could use `name` if `name` contains a `/`, and `~/${name}` otherwise? (This would not require a release note entry)
