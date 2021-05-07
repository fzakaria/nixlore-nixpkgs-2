From: "ahldr" <ahldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] init nimbo at 0.2.4
Date: Fri, 07 May 2021 09:00:06 +0000
Message-ID: <121633.c834190136@nixpkgs.nixlore.dev>
In-Reply-To: <121633@nixpkgs.nixlore.dev>
References: <121633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121633#issuecomment-834190136
X-GitHub-Login: ahldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've moved the package to `applications/misc` from `development/python-modules` and removed the `callPackage` line from `python-packages.nix`, it's now just
```
nimbo = with python3Packages; callPackage ../applications/misc/nimbo { };
```
in `all-packages.nix`
Is this use of `with python3Packages;` allowed? Otherwise the python dependency arguments don't get resolved, but I appreciate that I've been told (three?) times now that you're not allowed to use `with python3Packages;` or similar.
