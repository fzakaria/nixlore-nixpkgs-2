From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-lib: discard string context for X-Restart-Triggers
Date: Wed, 07 Jun 2023 18:04:51 +0000
Message-ID: <236367.c1581281886@nixpkgs.nixlore.dev>
In-Reply-To: <236367@nixpkgs.nixlore.dev>
References: <236367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236367#issuecomment-1581281886
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure what it's solving?

On my machine this removed some files which trigger restarts but are only used at build time for other files

``` 
 ➜ nix store diff-closures /nix/var/nix/profiles/system-259-link/ /nix/var/nix/profiles/system-260-link/
02overridedns: ε → ∅
extra-hwdb: ε → ∅
extra-udev: ε → ∅
ipv6-privacy-extensions.rules: ε → ∅
nameservers: ε → ∅
```

For example ipv6-privacy-extensions.rules is used to build {98,99}-ipv6-privacy-extensions.rules

```
 ➜ fd ipv6-privacy-extensions.rules /etc/
/etc/udev/rules.d/98-ipv6-privacy-extensions.rules
/etc/udev/rules.d/99-ipv6-privacy-extensions.rules
```

> In theory, if something isn't actually a dependency of the unit in some way, it shouldn't be in restartTriggers.

There are some use cases like restarting VMs or networking things which are not present on the actual machine and forgetting there discard string is easily done.

> But either way, you would expect the derivation to be present?

No, it is just a string which triggers a restart.

> Manually interacting with string contexts is hacky, we shouldnt.

No it isn't and in some core places we are already relying on it. It needs to be carefully chosen but this is a place where this is a good fit.

> What's the problem you're trying to solve here?

We don't actually need the derivations behind the strings logically.
