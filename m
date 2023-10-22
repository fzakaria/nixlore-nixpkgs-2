From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC: Minimise accidental users of `minimal-bootstrap` package set
Date: Sun, 22 Oct 2023 10:04:52 +0000
Message-ID: <244966.c1774051423@nixpkgs.nixlore.dev>
In-Reply-To: <244966@nixpkgs.nixlore.dev>
References: <244966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244966#issuecomment-1774051423
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Search and Repology use the packages.json we export as part of the channel tarballs. What's listed in the JSON is what they will show.

I think the solution to this issue is simply to not recurse into the `minimal-bootstrap` set; removing its attrs from the JSON.

There's two ways of doing that:

1. Remove the `recurseIntoAttrs` in all-packages.nix
2. Override it with `dontRecurseIntoAttrs` in `pkgs/top-level/packages-config.nix`

1\. would stop recursion for all tools making use of nix-env to generate the whole list of packages in Nixpkgs including tools such as ofBorg, nixpkgs-review and `nix-env -qa` while 2. would only affect tools consuming our generated packages JSON.
