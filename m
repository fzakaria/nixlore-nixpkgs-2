From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracee: 0.11.0 -> 0.13.0
Date: Tue, 14 Mar 2023 10:57:32 +0000
Message-ID: <220216.rc1135362894@nixpkgs.nixlore.dev>
In-Reply-To: <220216.rc1135248927@nixpkgs.nixlore.dev>
References: <220216@nixpkgs.nixlore.dev> <220216.rc1135248927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220216#discussion_r1135362894
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/tracee/default.nix b/pkgs/tools/security/tracee/default.nix
> @@ -59,27 +56,33 @@ buildGoModule rec {
> [...]
> +    # kept to match upstream while users migrate across
> +    mv ./dist/tracee-{ebpf,rules} $legacy/bin/
> +    mv ./dist/tracee.bpf.core.o $lib/lib/tracee/
> +    mv ./cmd/tracee-rules/templates $share/share/tracee/
>  
> -    mv ./dist/rules $out/share/tracee/
> -    mv ./cmd/tracee-rules/templates $out/share/tracee/
> +    ln -s $bin/bin/tracee $out/bin

rushing?
