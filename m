From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] input-remapper: init at unstable-2022-02-09 (and add nixos module)
Date: Mon, 17 Jan 2022 16:43:42 +0000
Message-ID: <155290.rc786165358@nixpkgs.nixlore.dev>
In-Reply-To: <155290.rc785824721@nixpkgs.nixlore.dev>
References: <155290@nixpkgs.nixlore.dev> <155290.rc785824721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155290#discussion_r786165358
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/input-remapper/default.nix b/pkgs/tools/inputmethods/input-remapper/default.nix
> @@ -0,0 +1,160 @@
> [...]
> +, fetchFromGitHub
> +, buildPythonApplication
> +, procps
> +, writeShellScriptBin
> +, findutils
> +, input_remapper_version ? "1.3.0"
> +, input_remapper_src_rev ? "76c3cadcfaa3f244d62bd911aa6642a86233ffa0"
> +, input_remapper_src_hash ? "sha256-llSgPwCLY34sAmDEuF/w2qeXdPFLLo1MIPBmbxwZZ3k="

If they're in the main set or set with let, then overriding them won't behave correctly because the reference to the commit hash in prePatch won't be updated.

Saw this approach here https://discourse.nixos.org/t/avoid-rec-expresions-in-nixpkgs/8293/7?u=lun

The approach further down suggested here https://github.com/NixOS/nixpkgs/pull/94198 (and then reimplemented in https://github.com/NixOS/nixpkgs/pull/119942) would be nicer but it isn't merged yet.
