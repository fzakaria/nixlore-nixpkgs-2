From: "msackman" <msackman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel 5.15 breaks bcache caches, causing data loss.
Date: Fri, 26 Nov 2021 11:22:58 +0000
Message-ID: <146384.c979901808@nixpkgs.nixlore.dev>
In-Reply-To: <146384@nixpkgs.nixlore.dev>
References: <146384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146384#issuecomment-979901808
X-GitHub-Login: msackman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@duzun Might be of interest: I've just written and added this to my configuration.nix:

```nix
let
  latestKernel = pkgs.linuxPackages_latest.kernel;
  latestPatch = lib.toInt (lib.versions.patch latestKernel.version);
  latestMinor = lib.toInt (lib.versions.minor latestKernel.version);
  latestMajor = lib.versions.major latestKernel.version;

  sensibleKernel = if latestPatch >= 5
                   then
                     pkgs.linuxPackages_latest
                   else
                     let
                       minor = latestMinor - 1;
                       attr = "linuxPackages_${latestMajor}_${toString minor}";
                     in builtins.getAttr attr pkgs;
in
{
  ...
  boot.kernelPackages = sensibleKernel;
  ...
}
```

Yes, this will absolutely go wrong when the major gets bumped. But still, may be useful until then.
