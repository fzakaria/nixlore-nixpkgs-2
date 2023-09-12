From: "JeremyKennedy" <JeremyKennedy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] bambu-studio: init at 01.06.02.04
Date: Tue, 12 Sep 2023 04:53:36 +0000
Message-ID: <206495.c1714962386@nixpkgs.nixlore.dev>
In-Reply-To: <206495@nixpkgs.nixlore.dev>
References: <206495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206495#issuecomment-1714962386
X-GitHub-Login: JeremyKennedy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey all, I am brand new to NixOS and wanted to get the latest BambuStudio version running. I had to fork @zhaofengli's repo and make some changes for it to pull the latest version. For anyone else in the same boat, here's how to run it using my changes:
```
export NIXPKGS_ALLOW_INSECURE=1
export NIXPKGS_ALLOW_UNFREE=1
nix run "github:JeremyKennedy/nixpkgs?ref=40a6c60e6cc97b0d5db17a20f9953c9dbf2e0ea5#bambu-studio" --impure
```

I've opened a PR for this change: https://github.com/zhaofengli/nixpkgs/pull/1

And for anyone looking to update to a future version (in case myself or @zhaofengli don't make the change in time):
1. Update BambuStudio's [default.nix](https://github.com/JeremyKennedy/nixpkgs/blob/40a6c60e6cc97b0d5db17a20f9953c9dbf2e0ea5/pkgs/applications/misc/bambu-studio/default.nix#L54) with the new version found on [the releases page](https://github.com/bambulab/BambuStudio/releases), and the hash using the `hash` output from the commands below, where `COMMIT` is the commit found on the releases page.
```
nix-shell -p nix-prefetch-git
nix-prefetch-git http://github.com/bambulab/BambuStudio COMMIT
```

2. Commit these changes to your own repo, then update the `nix run` command above with the commit hash from your commit.

Apologies if these steps are not detailed enough, I just wanted to quickly get the info out there for anyone else.
