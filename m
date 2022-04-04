From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/stage-1-systemd: Implement job scripts
Date: Mon, 04 Apr 2022 09:58:34 +0000
Message-ID: <167153.rc841565644@nixpkgs.nixlore.dev>
In-Reply-To: <167153.patch.beb02229fb92@nixpkgs.nixlore.dev>
References: <167153@nixpkgs.nixlore.dev> <167153.patch.beb02229fb92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167153#discussion_r841565644
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/systemd-unit-options.nix b/nixos/lib/systemd-unit-options.nix
> @@ -284,71 +284,107 @@ in rec {
> [...]
> +    })
> +    (mkIf (config.postStop != "") rec {
> +      jobScripts = makeJobScript "${name}-post-stop" config.postStop;
> +      serviceConfig.ExecStopPost = jobScripts;
> +    })
> +  ];
> +
> +  };

+1 for the clean diff. Maybe move the module(s) to a separate file after this pr?
