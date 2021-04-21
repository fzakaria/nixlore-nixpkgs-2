From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixelnuke: init 2019-05-19
Date: Wed, 21 Apr 2021 10:12:10 +0000
Message-ID: <119709.r640893038@nixpkgs.nixlore.dev>
In-Reply-To: <119709@nixpkgs.nixlore.dev>
References: <119709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119709#pullrequestreview-640893038
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> Missing top level entry.

This is still a problem. You need to make an entry for this derivation in `pkgs/top-level/all-packages.nix`, otherwise it essentially doesn't exist as a package in Nixpkgs. The file is organized into categories (search for `###`) and more-or-less alphabetically-ordered in those categories. Please pick a position suited for its type of application and ordered alphabetically-ish and add the following there:

```nix
  pixelnuke = callPackage ../applications/graphics/pixelnuke { };
```

Commit this change as well, then squash all of your commits into one `pixelnuke: init at unstable-2019-05-19` commit.
