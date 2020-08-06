From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hercules-ci-agent: init
Date: Thu, 06 Aug 2020 19:35:47 +0000
Message-ID: <94804.rc466641340@nixpkgs.nixlore.dev>
In-Reply-To: <94804.rc466600234@nixpkgs.nixlore.dev>
References: <94804@nixpkgs.nixlore.dev> <94804.rc466600234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94804#discussion_r466641340
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/hercules-ci-agent/deploy-keys.nix b/nixos/modules/services/continuous-integration/hercules-ci-agent/deploy-keys.nix
> @@ -0,0 +1,73 @@
> +{ config, lib, options, pkgs, ... }:

I'm not sure if I understand correctly, because it's not really reading as much as writing nixops configuration.
Are you suggesting to provide options such that

    services.hercules-ci-agent.nixops.clusterJoinToken.keyFile = ./cluster-join-token;
    services.hercules-ci-agent.nixops.binaryCachesJson.keyFile = ./binary-caches.json;

cause the appropriate NixOps configs to be set?

Or do you disapprove of the entire concept of setting NixOps options for the user? I do think this is a rather nice possibility with NixOS/NixOps to make things a bit easier to set up.
