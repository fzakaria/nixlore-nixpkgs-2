From: "jrgiacone" <jrgiacone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Btrfs not compressing nix/store where zfs does
Date: Tue, 26 Apr 2022 00:34:36 +0000
Message-ID: <170347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170347
X-GitHub-Login: jrgiacone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When building the system in a vm to test out which file system I will use I noticed btrfs taking up much more space than zfs at default settings. The only difference was the nix/store was on btrfs not compressing all my files such as ghc.

Both Files have the same configuration with the corresponding file system adds.

### Steps To Reproduce
Steps to reproduce the behavior:
1. create two separate vm using zstd with a zfs pool and btrfs forced-compression=zstd (note for btrfs you will have to edit the hardware-config file and manually add options as these do not get run on their own)
2. Build xmonad which will pull ghc 9.0.2 (using untable)

### Expected behavior
With the same compression levels and zstd, I expect the compression to be equivalent.

ncdu for Btrfs:
![2022-04-25-17:31:43-screenshot](https://user-images.githubusercontent.com/71910145/165195857-7b3c0708-a544-4851-a0a7-f1dc1288ac16.png)

ncdu for Zfs:
![2022-04-25-17:32:52-screenshot](https://user-images.githubusercontent.com/71910145/165195984-f2a587f2-c872-4f8c-b81a-674966b58daf.png)



### Notify maintainers
I'm sorry I could not find a btrfs

### Metadata
![2022-04-25-17:31:01-screenshot](https://user-images.githubusercontent.com/71910145/165195803-4e5af25a-cafe-4624-9b11-4433374fc6ed.png)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/170347
