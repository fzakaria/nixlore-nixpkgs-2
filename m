From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/frp: init frp module with a test
Date: Tue, 12 Sep 2023 13:50:27 +0000
Message-ID: <253995.rc1323078140@nixpkgs.nixlore.dev>
In-Reply-To: <253995.patch.f5a6aa1a1f47@nixpkgs.nixlore.dev>
References: <253995@nixpkgs.nixlore.dev> <253995.patch.f5a6aa1a1f47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253995#discussion_r1323078140
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/frp.nix b/nixos/modules/services/networking/frp.nix
> @@ -0,0 +1,99 @@
> [...]
> +            Type = "simple";
> +            Restart = "on-failure";
> +            RestartSec = 15;
> +            ExecStart = "${cfg.package}/bin/${executableFile} -c ${configFile}";
> +            StateDirectoryMode = serviceStateDirectoryMode;
> +            UMask = serviceUMask;
> +            # Hardening
> +            DynamicUser = true;

`DynamicUser` is not usually considered as an hardening option.
```suggestion
            DynamicUser = true;
            # Hardening
            UMask = serviceUMask;
```
