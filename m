From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cri-o: add OCI seccomp bpf hook support
Date: Fri, 05 Feb 2021 13:12:56 +0000
Message-ID: <111924.rc570957722@nixpkgs.nixlore.dev>
In-Reply-To: <111924.rc570928239@nixpkgs.nixlore.dev>
References: <111924@nixpkgs.nixlore.dev> <111924.rc570928239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111924#discussion_r570957722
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

Oh boy... I've been drinking too much [RFC42](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md) kool aid lately... I thought this was a nix attribute set! Sorry for the noise.

On that note... this does seem like a perfect candidate to convert to using structured attributes via a `settings` option... :smile:
