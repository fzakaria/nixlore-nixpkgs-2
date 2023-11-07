From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Automatically updated nixos channel pins
Date: Tue, 07 Nov 2023 01:51:21 +0000
Message-ID: <252057.rc1384249086@nixpkgs.nixlore.dev>
In-Reply-To: <252057.patch.a737426033d5@nixpkgs.nixlore.dev>
References: <252057@nixpkgs.nixlore.dev> <252057.patch.a737426033d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252057#discussion_r1384249086
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/channel/default.nix b/lib/channel/default.nix
> @@ -0,0 +1,4 @@
> +{ lib }:
> +{
> +  latestKnownNixOSChannelInfo = lib.importJSON ./pin.json;

```suggestion
  # This pin is updated to point to the most recent completely-successful
  # build of the Hydra channel which has the maximal set of pnames (i.e.
  # advances most conservatively).  Currently that Hydra channel is named
  # "nixos-unstable".
  latestKnownHydraChannelInfo = lib.importJSON ./pin.json;
```

I still remember how tremendously confusing it was to me that the `nixpkgs-unstable` channel actually tracks *darwin*, whereas the `nixos` channel is the one you want to follow if you use linux even if you don't use nixos.

Obviously changing the channel names is not on the table at this point, but maybe we can try to limit the propagation of this terribly-confusing naming scheme?
