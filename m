From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/frp: init frp module with a test
Date: Sat, 16 Sep 2023 16:46:44 +0000
Message-ID: <253995.rc1327982729@nixpkgs.nixlore.dev>
In-Reply-To: <253995.patch.f5a6aa1a1f47@nixpkgs.nixlore.dev>
References: <253995@nixpkgs.nixlore.dev> <253995.patch.f5a6aa1a1f47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253995#discussion_r1327982729
X-GitHub-Login: jian-lin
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

Can `Umask` be set to `0077`?

According to the output of `systemd-analyze security frp`, it seems that more hardening options can be added.  @zaldnoay do you want to work on this?

However, I think the current version is good enough to be merged since most of existing NixOS modules are not hardened at all.
