From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] oci-image: init scripts to build and upload image
Date: Sat, 16 Jul 2022 22:10:48 +0000
Message-ID: <119856.c1186306340@nixpkgs.nixlore.dev>
In-Reply-To: <119856@nixpkgs.nixlore.dev>
References: <119856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119856#issuecomment-1186306340
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case someone wonders, this PR still works quite well (14 months after the latest contribution).

- I've rebased the branch with latest `release-22.05`, without conflicts;
- Configured my `~/.oci` using OpenSSL commands provided in Oracle's documentation;
- Ran `./create-image.sh aarch64-linux`, it created the file without problems;
- Ran `./update-image.sh`, it automatically uploaded the file, created a temporary bucket, transformed the file in a custom image, as expected;
- Then it asked me to change the shape compatibility in a link, I've also used the chance to change the boot capability to only-UEFI (tried with BIOS in an earlier attempt, and it didn't boot);
- Meanwhile, the script took it time but deleted the file and bucket without destroying the custom image;
- Created an instance from it: new virtual network and new subnet, disabled all OS management plugins, and added my keys by uploading their `.pub` files;
- Once I had the public IP, I logged through SSH using the root user and one of the private keys.

Are you guys still interested in merging it?

**EDIT**: Meanwhile, I have to keep the `oci-common.nix` and `oci-options.nix` cloned in my modules...
