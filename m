From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install script 'mount: command not found'
Date: Thu, 09 Mar 2023 02:57:15 +0000
Message-ID: <220211.c1461193115@nixpkgs.nixlore.dev>
In-Reply-To: <220211@nixpkgs.nixlore.dev>
References: <220211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220211#issuecomment-1461193115
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't really know, but I at least found two sources that make me think the specific uses of mount/umount here will work without a setuid wrapper: 
- https://github.com/NixOS/nixpkgs/pull/95444
- https://unix.stackexchange.com/questions/107500/why-does-mount-have-the-suid-bit-set

I decided to see how a naive attempt at using resholve would work but stopped when it was obvious that there's some dynamic behavior in the script (stringly-inlining other scripts). resholve won't be able to see through stuff like that without some changes to script source.

If you just want to get mount/umount in with minimal effort, I'd just add them to the existing makeBinPath. Note that `mount` also appears in nixos-enter.

If you're curious, I pushed up my ~starter on resholving it: (https://github.com/abathur/nixpkgs/commit/514afe19bea6ad2fa4f23270e5a5a1a0b19e2c4a)
