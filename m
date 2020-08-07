From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hercules-ci-agent: init
Date: Fri, 07 Aug 2020 06:58:18 +0000
Message-ID: <94804.rc466857376@nixpkgs.nixlore.dev>
In-Reply-To: <94804.rc466600234@nixpkgs.nixlore.dev>
References: <94804@nixpkgs.nixlore.dev> <94804.rc466600234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94804#discussion_r466857376
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/hercules-ci-agent/deploy-keys.nix b/nixos/modules/services/continuous-integration/hercules-ci-agent/deploy-keys.nix
> @@ -0,0 +1,73 @@
> +{ config, lib, options, pkgs, ... }:

If your change the interface of nixops, doesn't that break all consumers and isn't that easier to fix in NixOS than countless user deployments?
To answer the question literally: you can refactor by adding compatibility logic that reads the `options` module parameter, where all options can be introspected, including those from nixops.

`services.hercules-ci-agent.clusterJoinTokenFile` etc is already available via `extraOptions` if you need something custom for some reason.

I find this "mispattern" position rather disappointing. Hercules CI users are expecting this high-level behavior from the out-of-tree module now. Do I really have to bother them to needlessly think about those details again? It seems like a step backwards.

https://github.com/NixOS/rfcs/pull/59 doesn't seem like a sufficiently mature solution just yet. I *might* be able to help the RFC a bit, but I don't think it should be a blocker.
