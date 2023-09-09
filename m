From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mercure: init at 0.15.5
Date: Sat, 09 Sep 2023 13:43:59 +0000
Message-ID: <242913.r1618640778@nixpkgs.nixlore.dev>
In-Reply-To: <242913@nixpkgs.nixlore.dev>
References: <242913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242913#pullrequestreview-1618640778
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I am a bit confused. The packages use exactly the same source. All the arguments are the same besides the `subPackages` and `excludedPackages`. Why is upstream maintaining both of these variants in the same repo / branch? Perhaps only one variant should be included in Nixpkgs. Even if not, could you at least merge the expressions into one?

I'd suggest the following:

Write a single `mercure/default.nix` file, with a `, legacy ? false` argument. Then, write a comment near it saying something like this:
```
# Enabling the legacy build will build only Go's subPackages <...>, 
# as documented upstream here: <link>
```
And in `all-packages.nix`, don't add `mercure-legacy`, especially if using it is considered discouraged, especially if it is called "legacy". Perhaps in the comment above, you can mention that in order to build it you have to add the package `(pkgs.mercure.override { legacy = true;})` to one's NixOS / home-manager configuration.
