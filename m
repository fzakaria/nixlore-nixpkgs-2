From: "jdbaldry" <jdbaldry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osquery: re-init at 5.5.1
Date: Mon, 12 Dec 2022 11:47:00 +0000
Message-ID: <201562.rc1045725033@nixpkgs.nixlore.dev>
In-Reply-To: <201562.rc1039962716@nixpkgs.nixlore.dev>
References: <201562@nixpkgs.nixlore.dev> <201562.rc1039962716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1045725033
X-GitHub-Login: jdbaldry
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

Yeah, it is a little unusual. I wonder if it is a design decision stemming from the configuration plugin model.
I guess an organization setting configuration through the `tls` plugin would expect their settings to be authoritative and the `filesystem` plugin behaves the same way for consistency.

The what of the behavior is defined in https://osquery.readthedocs.io/en/latest/deployment/configuration/#options and I can update the comment to reference this. I'll also replace "configuration file options" with "configuration plugin options"
