From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos rebuild fails with "No space left on device"
Date: Wed, 13 Oct 2021 03:43:29 +0000
Message-ID: <141417.c941889621@nixpkgs.nixlore.dev>
In-Reply-To: <141417@nixpkgs.nixlore.dev>
References: <141417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141417#issuecomment-941889621
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is the output of  these commands:
```
# Let's make sure that hardlinking is enabled...
nix show-config
# Double check there isn't some 40GB size package that is getting copied for a 1 second
# this may take a while...
for x in /nix/store/* ; do du -sh $x ; done | sort -h
# Let's check the size & free space of all the mount points
df -h
```

Certainly seems like something is getting copied which fills the drive so the copy dies. Then on line 235 in that script has a 'mkdir ... or die' clause at which point the rebuild switch is canceled so the temporary file is deleted.
