From: "golddranks" <golddranks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nofail mount option not having intended effect with ZFS
Date: Thu, 17 Jun 2021 12:13:22 +0000
Message-ID: <116678.c863187387@nixpkgs.nixlore.dev>
In-Reply-To: <116678@nixpkgs.nixlore.dev>
References: <116678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116678#issuecomment-863187387
X-GitHub-Login: golddranks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having the same problem with btrfs mounts, even though I'm setting `options = [ "nofail" ];` in my fileSystems directives in my configuration.nix. Here's an excerpt from my boot log:

$UUID is the device ID of the hard disk I'm considering non-essential.
$MOUNTNAME is the filesystem it contains.

```
[TIME] Timed out waiting for device /dev/disk/by-uuid/$UUID,
[DEPEND] Dependency failed for File System check on $UUID
[DEPEND] Dependency failed for /mnt/$MOUNTNAME
[DEPEND] Dependency failed for Local File Systems
```
