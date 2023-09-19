From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: ensure PATH is not clobbered for dropin service units
Date: Tue, 19 Sep 2023 00:04:42 +0000
Message-ID: <254378.c1724642690@nixpkgs.nixlore.dev>
In-Reply-To: <254378@nixpkgs.nixlore.dev>
References: <254378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254378#issuecomment-1724642690
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ElvishJerricco thanks for your comments. It occurs to me that I was looking at this problem from the wrong angle. As you mention NixOS does (and should) overwrite `PATH` for all services we import via `systemd.packages`. This isn't the problem I outlined in the attached issue, though. The problem I outlined is a special case when `nix` defines a template service and an instance of this template, *not* upstream.

After thinking this through and poking at the code for a few minutes I'm not left with a great answer on how to resolve my attached issue so it works intuitively in `nix`. I'm going to close this PR for now, leave the issue open, think about it some more, and use the following hack to resolve my immediate problem until I have a better solution we can implement in NixOS:

```
systemd.services."foo@bar" = {
  overrideStrategy = "asDropin";
  path = lib.mkForce []; # this will make sure we don't clobber PATH
};
```

Until I circle back to this I'm open to suggestions from anyone who has them.

:disappointed:
