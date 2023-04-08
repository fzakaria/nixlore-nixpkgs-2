From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sane-backends: fails to find any scanners
Date: Sat, 08 Apr 2023 20:44:36 +0000
Message-ID: <224569.c1500974557@nixpkgs.nixlore.dev>
In-Reply-To: <224569@nixpkgs.nixlore.dev>
References: <224569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224569#issuecomment-1500974557
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisected down to 
```
$  git bisect view --graph --oneline
*   f2499cd5ec2 Merge pull request #221215 from samuela/samuela/snappy
|\  
| * c3a42a047cf snappy: 1.1.9 -> 1.1.10
* 19680e9902c Merge pull request #217568 from trofi/stdenv-parallel-install
* 578fb7fd1ff Merge pull request #220557 from mweinelt/libxcrypt-strong
* 4472cf44eba treewide: Make yescrypt the default algorithm for pam_unix.so
* 909f394f28c pam: Make libxcrypt a non-optional dependency
* 0d7cd666520 nixos/users-groups: Update password scheme validation
* 4e300e071b9 libxcrypt: Build only with strong hashes
```
and weirdly disabling parallel installs (ie undoing 19680e9902c) does fix the issue, I don't know why.

Please test https://github.com/NixOS/nixpkgs/pull/225339 to confirm it is the right solution.
