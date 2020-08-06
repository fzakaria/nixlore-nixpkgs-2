From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hercules-ci-agent: init
Date: Thu, 06 Aug 2020 23:04:29 +0000
Message-ID: <94804.rc466731299@nixpkgs.nixlore.dev>
In-Reply-To: <94804.rc466600234@nixpkgs.nixlore.dev>
References: <94804@nixpkgs.nixlore.dev> <94804.rc466600234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94804#discussion_r466731299
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/hercules-ci-agent/deploy-keys.nix b/nixos/modules/services/continuous-integration/hercules-ci-agent/deploy-keys.nix
> @@ -0,0 +1,73 @@
> +{ config, lib, options, pkgs, ... }:

Reading nixops options from inside nixpkgs is really a mispattern - how can we ever refactor things without breaking it on the other side?

NixOS modules really should just provide options to configure services to file locations (with sane defaults), and don't contain any deployment-tool specific code.

https://github.com/NixOS/rfcs/pull/59 proposes a generic API for these things, but until there's progress on that front, I'd really suggest providing options like `services.hercules-ci-agent.clusterJoinTokenFile` and `services.hercules-ci-agent.binaryCachesJsonFile` - see the gitlab module for example.
