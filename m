From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild --use-remote-sudo fails with sudo error
Date: Wed, 22 Mar 2023 18:45:19 +0000
Message-ID: <118655.c1480085527@nixpkgs.nixlore.dev>
In-Reply-To: <118655@nixpkgs.nixlore.dev>
References: <118655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118655#issuecomment-1480085527
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This can be solved by setting `NIX_SSHOPTS` to `-t`
> 
> It just replies `Pseudo-terminal will not be allocated because stdin is not a terminal.` Adding another `-t` just makes it do nothing
> 
> (Not using google-oslogin)

So this is still a problem for me and the discourse link just above my post seems to indicate that it worked once and might be a (very old) regression, now.

Might be, that some combination of options causes that problem. Here is what I run: `nixos-rebuild switch --flake '.#maybeconfig' --builders '' --target-host myuser@targethost --use-remote-sudo --verbose` and the target host does not permit root-login, however in principle, sudo works for `myuser` - just not with `nixos-rebuild`.

And yes, it does seem to have something to do with the `controlPath` setting, because when I sometimes run it manually, I get the occasional:
```
unix_listener: cannot bind to path /tmp/nixos-rebuild.pjT31p/ssh-10.0.67.54.sOIwMFssqYkQzZeK: No such file or directory
```
and the verbose output says it's set by `-o ControlPath=/tmp/nixos-rebuild.pjT31p/ssh-%n`.

Also tried with `NIX_SSHOPTS=-t` and `-tt`, doesn't work reliably, but a bit better.
