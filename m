From: "tylerjl" <tylerjl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentelemetry-collector-contrib: 0.66.0 -> 0.76.1
Date: Fri, 12 May 2023 00:01:15 +0000
Message-ID: <230746.rc1191788595@nixpkgs.nixlore.dev>
In-Reply-To: <230746.rc1188350237@nixpkgs.nixlore.dev>
References: <230746@nixpkgs.nixlore.dev> <230746.rc1188350237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230746#discussion_r1191788595
X-GitHub-Login: tylerjl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/opentelemetry-collector/contrib.nix b/pkgs/tools/misc/opentelemetry-collector/contrib.nix
> @@ -2,28 +2,33 @@
> [...]
> +  # there is a nested go.mod
> +  sourceRoot = "source/cmd/otelcontribcol";
>  
>    # CGO_ENABLED=0 required for mac - "error: 'TARGET_OS_MAC' is not defined, evaluates to 0"
>    # https://github.com/shirou/gopsutil/issues/976
>    CGO_ENABLED = if stdenv.isLinux then 1 else 0;
>  
> +  # journalctl is required for the journald receiver

I think your feedback is right, I've edited my commit and squashed/rebase in c151963, let me know if that looks good to you.
