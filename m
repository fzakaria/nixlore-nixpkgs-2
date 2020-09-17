From: "LeUlukai" <LeUlukai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Update/jetbrains
Date: Thu, 17 Sep 2020 07:21:02 +0000
Message-ID: <97359.c694027524@nixpkgs.nixlore.dev>
In-Reply-To: <97359@nixpkgs.nixlore.dev>
References: <97359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97359#issuecomment-694027524
X-GitHub-Login: LeUlukai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Jetbrains does not use uniform URLs for their products. The problem in this case is MPS. There, the version is not only used in the file to be downloaded, but also **partly** (major.minor) in the path. Have a look at `default.nix`:
```nix
      url = "https://download.jetbrains.com/mps/2020.1/MPS-${version}.tar.gz";
```
The update script only changes the `version` and `sha256` variables and not the `url`. MPS has been updated from `2020.1` to `2020.2` and thus, the `url` has to be updated manually:
```nix
      url = "https://download.jetbrains.com/mps/2020.2/MPS-${version}.tar.gz";
```
Maybe there is a way to do this in the script as well? Unfortunately, I don't know perl good enough.
