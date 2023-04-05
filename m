From: "benxiao" <benxiao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.peft: init at 0.2.0
Date: Wed, 05 Apr 2023 07:05:45 +0000
Message-ID: <223920.rc1158103766@nixpkgs.nixlore.dev>
In-Reply-To: <223920.patch.71e8e2148d92@nixpkgs.nixlore.dev>
References: <223920@nixpkgs.nixlore.dev> <223920.patch.71e8e2148d92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223920#discussion_r1158103766
X-GitHub-Login: benxiao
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

does that mean it probably will not work well on darwin? should we limit it to linux, since macs don't support cuda anyway.
