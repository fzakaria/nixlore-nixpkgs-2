From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deploying nixos-unstable from 9a6aabc4 -> 937a9d1e breaks GLIBC on activation, requiring reboot
Date: Tue, 02 May 2023 10:45:14 +0000
Message-ID: <228899.c1531256681@nixpkgs.nixlore.dev>
In-Reply-To: <228899@nixpkgs.nixlore.dev>
References: <228899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228899#issuecomment-1531256681
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I don't think there's a good solution here, at least not for all the issues.  For example the `scudo` depends on `libstdc++`, but that library does not have a stable ABI, so some edge cases will break in the "Nix model" where we don't force every package on a system to a single version.
