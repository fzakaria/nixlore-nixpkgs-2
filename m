From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: fix wait-online on networking.useDHCP default configuration
Date: Mon, 02 Oct 2023 03:21:33 +0000
Message-ID: <258345.rc1342254563@nixpkgs.nixlore.dev>
In-Reply-To: <258345.patch.28ab2b278d78@nixpkgs.nixlore.dev>
References: <258345@nixpkgs.nixlore.dev> <258345.patch.28ab2b278d78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258345#discussion_r1342254563
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -91,6 +91,10 @@
>  
>  ## Backward Incompatibilities {#sec-release-23.11-incompatibilities}
>  
> +- `network-online.target` is no longer required by `multi-user.target`. This improves overall boot times and is consistent with the behaviour of other distributions.
> +
> +  Relatedly, `network-online.target` has been fixed to no longer time out for systems with `networking.useDHCP = true` and `systemd.network.enable = true`.

Should probably say `networking.useNetworkd` instead of `systemd.network.enable`, since the generic network is only configured when the former is enabled.
