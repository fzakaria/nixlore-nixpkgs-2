From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keter: init at 2.0.1
Date: Sat, 21 May 2022 23:26:49 +0000
Message-ID: <162484.rc878771397@nixpkgs.nixlore.dev>
In-Reply-To: <162484.r980883838@nixpkgs.nixlore.dev>
References: <162484@nixpkgs.nixlore.dev> <162484.r980883838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162484#discussion_r878771397
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/keter/config.nix b/nixos/modules/services/web-servers/keter/config.nix
> @@ -0,0 +1,87 @@
> [...]
> +
> +  # This indirection is required to ensure the nix path
> +  # gets copied over to the target machine in remote deployments.
> +  # Furthermore, it's important that we use exec to
> +  # run the binary otherwise we get process leakage.
> +  executable = writeShellScript "bundle-wrapper" ''
> +    #!/usr/bin/env bash
> +    export PATH=$PATH:${lib.makeBinPath [ coreutils ]}

Still here
