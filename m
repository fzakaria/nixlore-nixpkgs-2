From: "bratorange" <bratorange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/btrbk: init
Date: Wed, 07 Apr 2021 09:31:43 +0000
Message-ID: <118629.c814765676@nixpkgs.nixlore.dev>
In-Reply-To: <118629@nixpkgs.nixlore.dev>
References: <118629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118629#issuecomment-814765676
X-GitHub-Login: bratorange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Also did you take into account that the order of options matters:
> 
> volume ssh://foo
> ```
>  snapshot_dir var/lib/btrbk/remote
>  target /archive/btrbk
>  subvolume var/lib/bitwarden_backup
> ```
> 
> iirc target must appear before subvolume because otherwise, subvolume will use the target of the enclosing context. If you map it to the obvious nix, it fails because nix sorts keys alphabetically.

Oh no didn't knew that this was important. Thanks for the notice!


> I'm obviously biased but I think mine is more complete
> - supports several configuration files, which is necessary to have snapshots at several frequencies
> - sets systemd timers up
> - supports serving snapshots via ssh

Yeah I also so saw some smaller details, which were missing in my implementation. Like the extraPackages thing. I hadn't thought about this.

> 
> Your module also has advantages over mine:
> 
> - typechecking at evaluation time instead of build time
> - it has a test !

I have to say at this point that a lot of work of mine went into this, so either way so im a also biased. What I would like to add to this list is, that options are explicitly declared. My original goal here was to make it possible, that the description and documentation would be enough to be used for more simple cases, and that configuration would be relativ strait forward, even if you had not writen a config before.

On the other side I have to say, that I really like this service-like approach. If i am not mistaken, it is inspired a little bit by the way borgbackup is implemented.

 So my idea would be, to integrate my options into your module. For me it was a project over the last months. Especially the modules took a lot of time.

I know that this is no criteria for using or not using anything, but it leads to me being willing to put some more effort into it. And I think, from my obviously also biased view, that it would result in a better module after all.

But I don't know how committed you are to this. If you would like to I could close this pr, and I could make branch where we combine our approaches.

I am looking forward to hearing from you.

Edit: gramar
