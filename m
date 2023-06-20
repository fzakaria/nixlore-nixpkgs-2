From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: expunge functions from platforms
Date: Tue, 20 Jun 2023 08:34:20 +0000
Message-ID: <238331.c1598351509@nixpkgs.nixlore.dev>
In-Reply-To: <238331@nixpkgs.nixlore.dev>
References: <238331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238331#issuecomment-1598351509
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it creates a breaking change for third-party packagers, who will have to add conditionals to deal with the release vs unstable.

We can offer them a way to do so without breaking compatibility to 23.05 nor adding conditionals by adding the following functions to `lib.systems` in 23.05. This would be a simple solution without pushing taking action to 24.05.

```nix
{
  canExecute = builtins.getAttr "canExecute";
  emulatorAvailable = builtins.getAttr "emulatorAvailable";
  emulator = builtins.getAttr "emulator";
}
```

With this your requirement should be fulfilled:

> someone who maintains a repo with a package that cares about cross compilation will have the option to switch completely as soon as they learn that they need to make a switch.

My concern with https://github.com/NixOS/nixpkgs/pull/237512 especially is that it introduces new API surface which becomes obsolete as soon as we remove functions from the platform set—requiring another breaking change to remove it.
