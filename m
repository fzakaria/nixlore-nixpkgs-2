From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa has a huge amount of dependants
Date: Tue, 28 Feb 2023 11:25:30 +0000
Message-ID: <218232.c1448013778@nixpkgs.nixlore.dev>
In-Reply-To: <218232@nixpkgs.nixlore.dev>
References: <218232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218232#issuecomment-1448013778
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What actually solves the original issue is the decoupled structure I mentioned. Moving libgbm to its own output makes it harder to inadvertently depend on mesa directly. It's not exclusive, it's in addition and we likely want both.

I'd say something like this would be a good goal:

```Nix
{
  mesa_22_3_5 = callPackage ../development/libraries/mesa/22.3.5.nix { ... };
  mesa_22_3_6 = callPackage ../development/libraries/mesa/22.3.6.nix { ... };
  mesa_22 = mesa_22_3_6;
  mesa_23_0_0 = callPackage ../development/libraries/mesa/23.0.0.nix { ... };
  mesa_23 = mesa_23_0_0;
  mesa = mesa_22;
  libgbm = mesa_22_3_5.libgbm;
}
```

I'd begin with the decoupling started in https://github.com/NixOS/nixpkgs/pull/217883 and then refactor libgbm dependants to use "`libgbm`" which is an output of `mesa` like above afterwards.
