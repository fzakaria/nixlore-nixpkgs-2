From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sway: respect systemdSupport and dbusSupport
Date: Sun, 20 Feb 2022 05:58:20 +0000
Message-ID: <160972.c1046168900@nixpkgs.nixlore.dev>
In-Reply-To: <160972@nixpkgs.nixlore.dev>
References: <160972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160972#issuecomment-1046168900
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > But either way, I think systemd will still be linked by dependencies?
> 
> It definitely isn't linked by dependencies on my system. But I am not done upstreaming patches. Please be patient.
> 
> The fact that I was able to pull this off with so little effort was what sold me on nix.

Okay, I've submitted 12 pull requests, all very short.

If you apply all 12, and add the four lines below to your `overlays.nix`, you'll get a fully-functional linux userspace (sway, ungoogled-chromium, firefox, qutebrowser, emacs, alacritty, etc) without systemd anywhere, not even a compile-time dependency.  Verified with `nix-tree` on my "myPackages" derivation.

```
  (final: prev: { systemdMinimal = prev.eudev; })
  (final: prev: { systemd = prev.systemdMinimal; })
  (final: prev: { udev = prev.systemdMinimal; })
  (final: prev: { polkit = null; pcsclite = null; })
```

**It *is* possible.**

The same is possible for dbus.  Let's work through the `systemdSupport` PRs first.

The Darwin/MacOS folks did all the heavy lifting, they're the ones who deserve credit for this.  My PRs really just expose that feature on Linux, so we can enjoy it too.
