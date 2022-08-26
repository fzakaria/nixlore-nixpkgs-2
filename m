From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Enable oomd
Date: Fri, 26 Aug 2022 14:39:33 +0000
Message-ID: <169613.rc956114210@nixpkgs.nixlore.dev>
In-Reply-To: <169613.rc878663239@nixpkgs.nixlore.dev>
References: <169613@nixpkgs.nixlore.dev> <169613.rc878663239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169613#discussion_r956114210
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-oomd.nix b/nixos/tests/systemd-oomd.nix
> @@ -0,0 +1,36 @@
> [...]
> +    systemd.slices."-".sliceConfig = {
> +      ManagedOOMMemoryPressure = "kill";
> +      ManagedOOMMemoryPressureLimit = "1%";
> +    };
> +    # A service to bring the system under memory pressure
> +    systemd.services.testservice = {
> +      serviceConfig.ExecStart = "${pkgs.coreutils}/bin/tail /dev/zero";
> +    };

1 GiB is probably enough?
