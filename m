From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa has a huge amount of dependants
Date: Sat, 25 Feb 2023 13:27:15 +0000
Message-ID: <218232.c1445120565@nixpkgs.nixlore.dev>
In-Reply-To: <218232@nixpkgs.nixlore.dev>
References: <218232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218232#issuecomment-1445120565
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How separate are we talking? Thing is that it needs to be independent of updating our regular mesa or we'd be left with the same issue.

Another idea I've had would be to do something like

```Nix
{
  mesa_22_3_5 = callPackage ../development/libraries/mesa/22.3.5.nix { ... };
  mesa_22_3_6 = callPackage ../development/libraries/mesa/22.3.6.nix { ... };
  mesa_22 = mesa_22_3_6;
  mesa_23_0_0 = callPackage ../development/libraries/mesa/23.0.0.nix { ... };
  mesa_23 = mesa_23_0_0;
  mesa = mesa_22;
  libgbm = mesa_22_3_5;
}
```

and then only do libgbm bumps on staging.
