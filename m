From: "fiksn" <fiksn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Amazon-init fails due to OOM - t3a.nano ec2 instance with 512 MB RAM
Date: Sun, 02 May 2021 20:33:44 +0000
Message-ID: <119760.c830867737@nixpkgs.nixlore.dev>
In-Reply-To: <119760@nixpkgs.nixlore.dev>
References: <119760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119760#issuecomment-830867737
X-GitHub-Login: fiksn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think the two approaches are mutually exclusive. It's great to have support for shell scripts. But I wouldn't overload somebody who just wants to provision a t3a.nano AWS NixOS instance with "hey, you need to make sure to enable swap since nix needs a lot of memory". It should just work as advertised or people will switch to something different than NixOS. And yes, I believe most people should be quite comfortable writing such a shell script on their own. This is just about the UX. So I'd say your change offers a workaround that I am willing to try out. But it is not a solution to the problem I have mentioned in general.

Of course this illusion breaks down as soon as the system is installed and `nixos-rebuild switch` fails next time. But by then it is relatively easy to fix it and more crucially you already have the users commited to NixOS. (Ideally nix utilities should take care to work on memory constrained systems too somehow, but I can imagine that they shouldn't really be doing`swapon` :) ).

I found a place to put my test https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/ec2.nix, but it seems I can't
do even `nixos-build ec2.nix` - on my machine it fails with `ERROR: cptofs failed. diskSize might be too small for closure`
I have around 20 GB of disk space free and digging around it seems a 10 GB hdd is used by qemu. I know this should probably be a seperate issue. But it is related to writing a unit test for the stuff here, so it'd be great if you could help me out here or at least confirm `nixos-build ec2.nix` works for you.

BTW, why don't you put the configuration from S3 into /etc/nixos but /var/lib/nixos-config?
