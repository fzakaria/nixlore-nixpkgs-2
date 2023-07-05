From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osquery: re-init at 5.5.1
Date: Wed, 05 Jul 2023 15:38:44 +0000
Message-ID: <201562.rc1253297937@nixpkgs.nixlore.dev>
In-Reply-To: <201562.rc1039962716@nixpkgs.nixlore.dev>
References: <201562@nixpkgs.nixlore.dev> <201562.rc1039962716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1253297937
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/osquery.nix b/nixos/tests/osquery.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +      # osquery binaries respect configuration from the Nix config option.
> +      machine.succeed("echo 'SELECT value FROM osquery_flags WHERE name = \"utc\";' | osqueryi --flagfile ${flags.flagfile} | tee /dev/console | grep -q ${boolToString utc}")
> +
> +      # osquery binaries respect configuration from the Nix flags option.
> +      machine.succeed("echo 'SELECT value FROM osquery_flags WHERE name = \"config_refresh\";' | osqueryi --flagfile ${flags.flagfile} | tee /dev/console | grep -q ${config_refresh}")
> +
> +      # Demonstrate that osquery binaries prefer configuration file options over CLI flags.

I resolve this discussion since @znewman01 approved the MR.
