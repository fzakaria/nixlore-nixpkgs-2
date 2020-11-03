From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot nixos-rebuild switch due to cpio segfault
Date: Tue, 03 Nov 2020 15:48:11 +0000
Message-ID: <102624.c721211376@nixpkgs.nixlore.dev>
In-Reply-To: <102624@nixpkgs.nixlore.dev>
References: <102624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102624#issuecomment-721211376
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Soo, I managed to get out of this situation by executing a `nix-collect-garbage -d` and then a `nixos-rebuild switch`, but this was a very stressful experience, because nixos had deleted every boot entry, and failed midway, so for a while, I did not have any boot entry :fearful: 

From what I have gathered, every program using the old version of glibc just segfaulted, so when trying to add boot entries of my old generations, it tried to append the initrd secrets, failed, and no boot entry was written.

I'm not sure why the programs using the old glibc segfaulted, but I think that at least we should ensure that we have some boot entries ^^ (either by continuing after an error, or restoring the previous entries)
