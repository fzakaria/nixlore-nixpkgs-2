From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keter: init at 2.0.1
Date: Sat, 21 May 2022 23:28:28 +0000
Message-ID: <162484.rc878771489@nixpkgs.nixlore.dev>
In-Reply-To: <162484.r980883838@nixpkgs.nixlore.dev>
References: <162484@nixpkgs.nixlore.dev> <162484.r980883838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162484#discussion_r878771489
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/keter/config.nix b/nixos/modules/services/web-servers/keter/config.nix
> @@ -0,0 +1,87 @@
> [...]
> +  # any change to the systemd unit can cause brief windows of downtime
> +  # because nixos has to restart the unit.
> +  keter = {
> +    description = "keter app loader";
> +    script = ''
> +      set -xe
> +      mkdir -p ${incoming}
> +      { tail -F /opt/keter/log/keter/current.log -n 0 & ${keter}/bin/keter ${globalKeterConfigFile}; }

Why `/opt`? This is (almost) not a thing in NixOS.

Also, does `tail` die with the rest of the service? Check `journalctl` as it might be complaining about that on service restart.
