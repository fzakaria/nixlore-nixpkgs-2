From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-boot: Add mirroredBoots
Date: Sat, 05 Apr 2025 01:23:04 +0000
Message-ID: <246897.c2780113171@nixpkgs.nixlore.dev>
In-Reply-To: <246897@nixpkgs.nixlore.dev>
References: <246897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246897#issuecomment-2780113171
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The issue is that if the bootloader or another OS (when you dual boot) modifies files on the ESP, these modifications are not accounted for when you mirror the ESP via the mechanism from this PR. If you just rsync the entire ESP to a different location, you also copy these modifications.

@nikstur There may be situations where you want the semantics you describe.

But in many situations, especially servers, I want on the ESP _exactly_ what's declared in Nix, and nothing else. On servers, there usually aren't other OSs either.

So those concerns **should not stop this PR.**

Instead, the docs of the `mirroredBoots` option being added here by @Gerg-L should just explain exactly what it does, and what the drawbacks are (mentioning your point). Then **the user can decide** whether to use this option or not.

There would also be nothing against offering 2 mechanisms (the one proposed in this PR, and one that implements it with `rsync`), between which the user can choose for their desired behaviour. But that should not block building the first of them.

On servers, the main thing many people care about is that if a disk fails, the system keeps booting. For that to work with `systemd-boot`, we need a `mirroredBoots` approach. Otherwise, we have to continue to use GRUB to get that (fine by me, I do that, but I know there are many people that prefer `systemd-boot` for its simplicity).

So in my opinion, this PR should be re-opened.
