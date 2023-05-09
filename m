From: "tylerjl" <tylerjl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentelemetry-collector-contrib: 0.66.0 -> 0.76.1
Date: Tue, 09 May 2023 15:21:31 +0000
Message-ID: <230746.rc1188773355@nixpkgs.nixlore.dev>
In-Reply-To: <230746.rc1188350237@nixpkgs.nixlore.dev>
References: <230746@nixpkgs.nixlore.dev> <230746.rc1188350237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230746#discussion_r1188773355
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

Correct - it's just a runtime dependency if people want to use the journald receiver. I'm using this branch for the new version's features and it was indeed picking up `journalctl` from my full NixOS system `$PATH`, but it failed when building the package in the bare-bones `checkPhase` environment.

I'm inclined to agree that _most_ people will have `journalctl` available in a typical system. In that regard I'd be happy just leaving it out (not even an optional argument), but when I added `systemdMinimal` to `checkInputs` I was still getting test failures - is there another place that check runtime dependency should go?

Thinking about an argument, maybe that's a reasonable middle ground. Then it can be left alone for most people who are going to have `journalctl` in-`$PATH` in almost all NixOS cases, but if someone runs it in a weird context they can always pass it in. The only remaining thing I'm unsure about is the `checkInputs` question.
