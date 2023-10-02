From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: fix wait-online on networking.useDHCP default configuration
Date: Mon, 02 Oct 2023 08:43:12 +0000
Message-ID: <258345.rc1342423505@nixpkgs.nixlore.dev>
In-Reply-To: <258345.rc1342408050@nixpkgs.nixlore.dev>
References: <258345@nixpkgs.nixlore.dev> <258345.rc1342408050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258345#discussion_r1342423505
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/testing/test-instrumentation.nix b/nixos/modules/testing/test-instrumentation.nix
> @@ -131,6 +131,19 @@ in
> [...]
> +    #
> +    # Previously this hack was applied under all configurations and broke
> +    # things; see:
> +    # - https://github.com/systemd/systemd/issues/27822
> +    # - https://github.com/systemd/systemd/issues/29388
> +    # - https://github.com/NixOS/nixpkgs/issues/180175
> +    # - https://github.com/NixOS/nixpkgs/commit/15d761a525a025de0680b62e8ab79a9d183f313d#commitcomment-128564097
> +    systemd.targets.network-online.wantedBy = [ "multi-user.target" ];

Probably. I don't have the machine time to go and run the entire testsuite and find out which ones are sketchy. It's also possible that some services themselves have their deps mis-declared. Overall this is a big can o worms.

I'm actually feeling quite dubious about the idea of patching the tests with a bad hack, because it means that the tests won't catch the bugs, our users perhaps will.
