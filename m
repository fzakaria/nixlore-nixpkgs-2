From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support for Apple Silicon (aarch64-darwin)
Date: Wed, 18 Nov 2020 16:06:54 +0000
Message-ID: <95903.c729781042@nixpkgs.nixlore.dev>
In-Reply-To: <95903@nixpkgs.nixlore.dev>
References: <95903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95903#issuecomment-729781042
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> expecting (especially new) users to partition their disks to try out nix is already unreasonable enough. 

Not that I don't roughly agree with the sentiment, but I have some nits:
- Unless they want it to be encrypted, we don't ask _them_ to _do_ anything. They just have to let the installer do it.
- It's just adding an APFS volume, which isn't the same as repartitioning. They're pretty simple to create and delete. We aren't allocating fixed amounts of space.

> It's a long way from the "just delete the /nix dir if you want to remove nix" that gave me the confidence it was worth a shot.

The uninstall story, however, is (currently) a mess--but I'm actually feeling pretty hopeful here. 

I'm working on fixing the encryption case mentioned above, and in the process it ended up making sense to me to add some code for "curing" leftover artifacts (I already feel like the installer halts and dumps directions too often--I'm trying to avoid making that problem worse). This process is actually producing some code and UI/X idioms that (I think) naturally lend themselves to the "uninstall" task. If/when this is done-and-merged, I think adding an `--uninstall` flag to the installer will be pretty feasible with some help.
