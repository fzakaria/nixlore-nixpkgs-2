From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.peft: init at 0.2.0
Date: Wed, 05 Apr 2023 13:44:12 +0000
Message-ID: <223920.rc1158542220@nixpkgs.nixlore.dev>
In-Reply-To: <223920.rc1158103766@nixpkgs.nixlore.dev>
References: <223920@nixpkgs.nixlore.dev> <223920.rc1158103766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223920#discussion_r1158542220
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/accelerate/default.nix b/pkgs/development/python-modules/accelerate/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +    # try to download data:
> +    "FeatureExamplesTests"
> +    "test_infer_auto_device_map_on_t0pp"
> +  ] ++ lib.optionals (stdenv.isLinux && stdenv.isAarch64) [
> +    # usual aarch64-linux RuntimeError: DataLoader worker (pid(s) <...>) exited unexpectedly
> +    "CheckpointTest"
> +  ];
> +  # numerous instances of torch.multiprocessing.spawn.ProcessRaisedException:

My guess is that you could probably fix this issue, if it's not just an artifact of the test setup, by configuring `torch.multiprocessing` at runtime but I don't have a Mac to test on myself.

May be worth keeping on Mac for inference although that'd likely also be incredibly slow?
