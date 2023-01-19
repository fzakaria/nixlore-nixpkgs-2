From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discourage/prohibit inheriting from package sets in callPackage
Date: Thu, 19 Jan 2023 11:00:03 +0000
Message-ID: <204303.c1396789370@nixpkgs.nixlore.dev>
In-Reply-To: <204303@nixpkgs.nixlore.dev>
References: <204303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204303#issuecomment-1396789370
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something like

```Nix
  callPackagesWithExtraSets [ pkgs python3Packages ] ...;
```

or

```Nix
  callPackagesWithExtraSet (python3Packages // { inherit (pkgs) zstd; }) ...;
```

could work. Here, `pkgs` would take precedence over python.
