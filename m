From: "iwanb" <iwanb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ERROR: Could not find a version that satisfies the requirement packaging (from > ERROR: No matching distribution found for packaging
Date: Sat, 13 Aug 2022 10:28:51 +0000
Message-ID: <186352.c1214134151@nixpkgs.nixlore.dev>
In-Reply-To: <186352@nixpkgs.nixlore.dev>
References: <186352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186352#issuecomment-1214134151
X-GitHub-Login: iwanb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to specify all the dependencies of clu: https://github.com/google/CommonLoopUtils/blob/main/setup.py#L46

See 17.27.1.2.2. Handling dependencies in the manual:
https://nixos.org/manual/nixpkgs/unstable/

As argument to buildPythonPackage:
```
propagatedBuildInputs = [ pyprev.flax ... ];
```

Since this is not currently in nixpkgs, this is not a bug or build failure. If you would like to see it in nixpkgs, open an issue with the "Packaging request" template.

To get something working quickly you might have better luck with Python tools like:

https://github.com/DavHau/mach-nix

https://github.com/nix-community/poetry2nix
