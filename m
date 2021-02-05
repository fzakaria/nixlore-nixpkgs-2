From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cri-o: add OCI seccomp bpf hook support
Date: Fri, 05 Feb 2021 12:17:18 +0000
Message-ID: <111924.rc570928239@nixpkgs.nixlore.dev>
In-Reply-To: <111924.patch.e2b7bdd08d2f@nixpkgs.nixlore.dev>
References: <111924@nixpkgs.nixlore.dev> <111924.patch.e2b7bdd08d2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111924#discussion_r570928239
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/cri-o.nix b/nixos/modules/virtualisation/cri-o.nix
> @@ -103,7 +103,10 @@ in
>        cgroup_manager = "systemd"
>        log_level = "${cfg.logLevel}"
>        pinns_path = "${cfg.package}/bin/pinns"
> -      hooks_dir = []
> +      hooks_dir = [

Maybe this instead:
```
hooks_dir = lib.optionals config.virtualisation.containers.ociSeccompBpfHook.enable [ ''"${config.boot.kernelPackages.oci-seccomp-bpf-hook}",'' ];
```

🤷‍♂️
