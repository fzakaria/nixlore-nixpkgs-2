From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [22.05] Miscellaneous security patches/backports
Date: Fri, 02 Sep 2022 06:15:23 +0000
Message-ID: <187893.c1235109325@nixpkgs.nixlore.dev>
In-Reply-To: <187893@nixpkgs.nixlore.dev>
References: <187893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187893#issuecomment-1235109325
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`sqlite`: we have this top-level attribute, both in nixpkgs master and 22.05:
```nix
{
  sqlite-replication = sqlite.overrideAttrs (oldAttrs: rec {
    name = "sqlite-${version}";
    version = "3.27.2+replication3";
    src = fetchFromGitHub {
      owner = "CanonicalLtd";
  # [...]
```

which is now [broken](https://hydra.nixos.org/log/c4vn91kdrllhlzshbvdv7rx3xpsxy2yj-sqlite-3.27.2+replication3.drv) because the patch won't apply (on 22.05).  But as it's much older version, I suspect it's accumulated vulnerabilities, too (same version on both nixpkgs branches).
