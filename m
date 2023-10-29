From: "the-furry-hubofeverything" <the-furry-hubofeverything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] blender: implement multiple versions, move to fetchFromGitea
Date: Sun, 29 Oct 2023 04:00:14 +0000
Message-ID: <257780.c1783991832@nixpkgs.nixlore.dev>
In-Reply-To: <257780@nixpkgs.nixlore.dev>
References: <257780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257780#issuecomment-1783991832
X-GitHub-Login: the-furry-hubofeverything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All right!

- renamed "derivation.nix" to "generic.nix", and used dedicated commit to rename (since Github couldn't pick it up)
- move from using `python` as argument to `pythonPackages`, and removed all instances of `python.pkgs` 
  - as `python` is defined as `pythonPackages.python`, the python version is dependent on `pythonPackages`, so conflicts should not happen
- moved `withPackages` from default.nix to generic.nix (using finalAttrs) to respect overrides
- while I was at it, I removed "rec" in favour of "finalAttrs". 

@SomeoneSerge @SuperSandro2000
