From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: ensure PATH is not clobbered for dropin service units
Date: Mon, 11 Sep 2023 12:00:17 +0000
Message-ID: <254378.r1619825166@nixpkgs.nixlore.dev>
In-Reply-To: <254378@nixpkgs.nixlore.dev>
References: <254378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254378#pullrequestreview-1619825166
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the notice, this might solve the issue I've been having with the templated microvm.nix units. But there might be another noteworthy scenario hiding here: Setting the path on a `asDropin` unit, will now have a different behavior than before:

```nix
systemd.services."foo@bar" = {
  overrideStrategy = "asDropin";
  path = [pkgs.hello];
};
```

Previously, this added pkgs.hello to the path including all the default stuff, but now it will have only pkgs.hello without coreutils, grep, etc. since the generated `Environment=PATH=` statement on the instance will override the inherited statement on the template.

I'm not sure how problematic that will be in reality, but it seems like adding packages to override units is not easily possible without repeating the defaults. So maybe the defaults should also be included if `path` is defined in an `asDropin` unit.
