From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-synapse: Harden systemd serivce
Date: Thu, 25 Aug 2022 10:13:33 +0000
Message-ID: <188174.rc954780947@nixpkgs.nixlore.dev>
In-Reply-To: <188174.rc954337415@nixpkgs.nixlore.dev>
References: <188174@nixpkgs.nixlore.dev> <188174.rc954337415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188174#discussion_r954780947
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
> @@ -759,6 +759,37 @@ in {
> [...]
> +        RestrictRealtime = true;
> +        RestrictSUIDSGID = true;
> +        SystemCallArchitectures = "native";
> +        SystemCallFilter = [
> +          "~@clock" "~@cpu-emulation" "~@debug"
> +          "~@mount" "~@obsolete" "~@reboot"
> +          "~@swap" "~@privileged" "~@resources"
> +        ];

Yeah, that looks more managable.
