From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Path library design
Date: Fri, 02 Dec 2022 19:30:18 +0000
Message-ID: <200718.c1335719260@nixpkgs.nixlore.dev>
In-Reply-To: <200718@nixpkgs.nixlore.dev>
References: <200718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200718#issuecomment-1335719260
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I paired with @fricklerhandwerk today and made some changes:

- Changes the agreed-upon design slightly to make types of functions
  clearer:
  - Previously `path.join` worked on a list of paths, but required all but
    the first component to relative. This is now split into two functions:
    - `path.append <path> <string>` takes care of appending a relative
      path to an absolute path.
    - `path.relative.join [ <string> ]` takes care of joining relative
      paths together
  - `path.normalise` -> `path.relative.normalise`, because we don't need
    normalisation on absolute paths, Nix already takes care of that, and
    we use the `path.relative` namespace for anything only relating to
    relative paths

- Some more bikeshedding for the `relativeTo` name. I think `relativeTo`
  is pretty good, but @fricklerhandwerk likes other suggestions more
- Adds some suggestions for partial ordering checks on paths
- Adds a `difference` function, which can take care of common prefix and
  subpath calculations between any number of paths.
