From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd depends on different derivation of systemd
Date: Fri, 02 Oct 2020 11:11:26 +0000
Message-ID: <98094.c702673000@nixpkgs.nixlore.dev>
In-Reply-To: <98094@nixpkgs.nixlore.dev>
References: <98094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98094#issuecomment-702673000
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Again; PRs are welcome if you consider this a major blocker. Neither I or @flokli have time to work on this the coming days. This PR has been in the 20.09 branch for over a month.  and was opened 2 months ago. 

As I said I don't see why we wouldn't backport a closure-bloat reduction PR, as already discussed in this ticket..    We won't change the major version of systemd; just change how it is packaged. Do you think that's an unacceptable solution? Why?

What is the alternative solution? Revert 20.09 branch back to 243 or 245? The patches will be rather tricky to revert as unstable went through multiple systemd versions between 20.03 and 20.09 (both 245 and 246) and I think there are new nixos modules that depend on behaviour introduced in recent systemd versions.  But perhaps it's worth reverting to `245` which I think didn't have this cyclic dependency yet. 

It would be unfortunate as I know there are some people like @andir who are waiting for IPv6 fixes that landed in 246
