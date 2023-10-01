From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: fix wait-online on networking.useDHCP default configuration
Date: Sun, 01 Oct 2023 08:14:43 +0000
Message-ID: <258345.c1742000586@nixpkgs.nixlore.dev>
In-Reply-To: <258345@nixpkgs.nixlore.dev>
References: <258345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258345#issuecomment-1742000586
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we somehow roll an epoch for tests? Like, do this janky workaround and insert a "stateVersion" equivalent thing into all the existing tests and then apply the new behaviour by default?

I don't see why this is necessary. stateVersion is meant to deal with changes of *state*, and test VMs are ephemeral.

I'm fine with adding this hack into test-instrumentation.nix and subsequently updating VM tests to work without this assumption, but I don't think we should add brittle code trying to solve a problem we shouldn't have in first place.
