From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/networking: Add a read-only option for the FQDN
Date: Fri, 15 Jan 2021 11:25:14 +0000
Message-ID: <100155.c760885858@nixpkgs.nixlore.dev>
In-Reply-To: <100155@nixpkgs.nixlore.dev>
References: <100155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100155#issuecomment-760885858
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I gave this a try locally by cherry-picking this into my local checkout.

I then manually edited `nixos/modules/services/networking/smokeping.nix` and modified the `default` of `services.smokeping.hostName` to be `config.networking.fqdn` (cause I assume that'd be a location where people would use this option)

I then did a `nixos-rebuild switch -I nixpkgs=/path/to/checkout`, but got the evaluation failure:

```
while evaluating the attribute 'default' at /home/flokli/dev/nixos/nixpkgs-outbox/nixos/modules/tasks/network-interfaces.nix:404:7:
The FQDN is required but cannot be determined. Please make sure that
both networking.hostName and networking.domain are set properly.
```

However, my system configuration sets both `networking.hostName`, as well as `networking.domain`. I assume the `default` of `networking.fqdn` (which is at `network-interfaces.nix:404`) is evaluated to early, before `hostName` and `domain` is set…
