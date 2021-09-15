From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix flake not working in git repository with LFS
Date: Wed, 15 Sep 2021 12:09:22 +0000
Message-ID: <137998.c919962071@nixpkgs.nixlore.dev>
In-Reply-To: <137998@nixpkgs.nixlore.dev>
References: <137998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137998#issuecomment-919962071
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
cd /tmp/
mkdir test
cd test/
git init
git lfs install
curl -OL https://github.com/NixOS/nixpkgs/archive/refs/heads/master.zip
git lfs track "*.zip"
git add .gitattributes
git add .
git commit -m "Initial commit"
git lfs ls-files
cat /tmp/test/flake.nix
{
  outputs = inputs@{ self, nixpkgs }:
  {
    legacyPackages = nixpkgs.legacyPackages;
  };
}
nix build .#hello
```
~~does not reproduce for me (on nixos-unstable though). Does it for you on your channel? (Maybe you need to download a smaller zip for me that took really long). Does your flake.nix look different?~~
