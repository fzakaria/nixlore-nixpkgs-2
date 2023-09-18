From: "zaldnoay" <zaldnoay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/frp: init frp module with a test
Date: Mon, 18 Sep 2023 02:53:04 +0000
Message-ID: <253995.rc1328208951@nixpkgs.nixlore.dev>
In-Reply-To: <253995.rc1327982729@nixpkgs.nixlore.dev>
References: <253995@nixpkgs.nixlore.dev> <253995.rc1327982729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253995#discussion_r1328208951
X-GitHub-Login: zaldnoay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/frp.nix b/nixos/modules/services/networking/frp.nix
> @@ -0,0 +1,93 @@
> [...]
> +            Type = "simple";
> +            Restart = "on-failure";
> +            RestartSec = 15;
> +            ExecStart = "${cfg.package}/bin/${executableFile} -c ${configFile}";
> +            StateDirectoryMode = optionalString isServer "0700";
> +            DynamicUser = true;
> +            # Hardening
> +            UMask = optionalString isServer "0007";

This option is copied from the previous PR, I think setting it to `0077` should work. However, this PR has been merged, so I would not like to modify it for now.
