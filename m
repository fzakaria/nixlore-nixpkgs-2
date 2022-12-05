From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tailscale: services.tailscale.loginServer && services.tailscale.preAuthKey && systemd.services.tailscale-autoconnect
Date: Mon, 05 Dec 2022 17:00:51 +0000
Message-ID: <204622.c1337733190@nixpkgs.nixlore.dev>
In-Reply-To: <204622@nixpkgs.nixlore.dev>
References: <204622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204622#issuecomment-1337733190
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We almost certainly want to wait a beat before exploring this. Tailscale 1.34 is about to ship with user account switching, which changes the interfaces for connecting an account and specifying custom control servers. If we try to ship something now with 1.32, we'll just have to tear it out again in a week.

The authkey is a secret, so per NixOS's conventions should only be specifiable as a file on disk IMO. So I would lose the file: syntax and call it `authkeyPath` or something. If someone really wants to ship a world-readable authkey in their image, they can always use one of the various file management parts of NixOS to install a secret on disk.

Lose the sleep in the shell script. The logic you actually want there is to loop waiting for the unix socket path to exist. Once it exists, the CLI can connect to tailscaled without races. The status check also needs to be a bit more intelligent, because otherwise every time the authentication expires or the admin de-authorizes the machine in the admin panel, this logic will freak out and try to reauth, which will knock the machine offline rather than do anthing useful.

Honestly, this logic is complex enough that it almost certainly wants to be a program more advanced than a shell script. Ideally we'd teach the tailscale CLI to do "only do this login if you've never been authed before" or something, because that's behavior we want all over the place, and these `tailscale up` hacks only do that if you ignore the edge cases.

In general I have no objections to the idea, just ^ a bunch of thoughts about how to implement it so that it won't break constantly in future :)
