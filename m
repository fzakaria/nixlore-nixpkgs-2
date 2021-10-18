From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-daemon systemd unit security
Date: Mon, 18 Oct 2021 19:10:34 +0000
Message-ID: <141991.c946081144@nixpkgs.nixlore.dev>
In-Reply-To: <141991@nixpkgs.nixlore.dev>
References: <141991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141991#issuecomment-946081144
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> Doesn't any distribution have an option to install some updates automatically? 
>
>My prev experiences with the auto-update daemons were terrible since config files are left intact, services being disrupted by updates. With nix, the experience is awesome. My point is, if you say because auto-update need omnipotence, than it should be a separate service without any attack surfaces. 

Auto-update without any network attack surface sounds not very useful.

Nix is more than auto-update because it is a general package manager daemon allowing some user control. Which might have non-sudo implementations in other distributions, but I am not sure how they would be called. Something that would include PolicyKit and DBus, I guess, making sandboxing even more complicated.

>> Presumably, if the attacker manages to create a socket of type Nix should not create, ...
>
>I was thinking of someone fuzzing nix finding a type confusing etc doing ROP over nix-daemon.socket.

Given how few sockets and how many files Nix opens, I would still expect some more file-based attack to be more likely to be found. Although I guess only a succesful fuzzing will tell…

>> Separate from what? It surely restricts what is available to builds, but as it spawns them they cannot have more than the daemon has. I guess you could fork Nix and make a daemon that writes to the store and the daemon that starts the builds separate processes with different sandboxing, but this is a lot of work and not on the level of the service file. Protocol audit and fuzzing could surely be useful in any case, no question there.
>This mite be interesting though it should be evident what we would gain if builder and system manager are separate entities.

Well, if you want systemd service sandboxing, then you want components with different activity and risk profile to be different services so they can be sandboxed according to the least authority sufficient to perform the duties…

>Another point I am curious about is what are proper auditd rules? It would be wonderful if we can build up a default auditd ruleset for nixos so that we can track whats going on on the overall system.
