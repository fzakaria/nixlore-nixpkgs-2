From: "rgrunbla" <rgrunbla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot install packages in user environment anymore on NixOS (22.05) `error: this derivation has bad 'meta.outputsToInstall' `
Date: Sun, 11 Sep 2022 07:02:10 +0000
Message-ID: <189555.c1242901397@nixpkgs.nixlore.dev>
In-Reply-To: <189555@nixpkgs.nixlore.dev>
References: <189555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189555#issuecomment-1242901397
X-GitHub-Login: rgrunbla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FWIW my problem was resolved by running `nix-env -u --always` (the `--always` flag is what made the difference and fixed the setup).

It worked here too !

```console
[remy@typhoon:~]$ nix-env -iA nixos.jq
installing 'jq-1.6'
building '/nix/store/3wjvna39byy1h06yaw2dm2zgb2wb8ixg-user-environment.drv'...

```

Looking at the manual, it says:

```
• --always
  In addition to upgrading to newer versions, also “upgrade” to derivations that have the same or a lower version. I.e., derivations may actually be downgraded depending on what is available  in  the
  active Nix expression.
```

So I guess at some point, there was something broken in nix (weird, because my new nix has not been upgraded, it's still "nix (Nix) 2.9.1"), and it was not updating…
