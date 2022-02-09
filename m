From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] input-remapper: init at unstable-2022-02-09 (and add nixos module)
Date: Wed, 09 Feb 2022 16:09:43 +0000
Message-ID: <155290.rc802832927@nixpkgs.nixlore.dev>
In-Reply-To: <155290.rc785609533@nixpkgs.nixlore.dev>
References: <155290@nixpkgs.nixlore.dev> <155290.rc785609533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155290#discussion_r802832927
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/input-remapper/default.nix b/pkgs/tools/inputmethods/input-remapper/default.nix
> @@ -0,0 +1,163 @@
> [...]
> +, fetchFromGitHub
> +, buildPythonApplication
> +, procps
> +, writeShellScriptBin
> +, findutils
> +, input_remapper_version ? "1.3.0"
> +, input_remapper_src_rev ? "76c3cadcfaa3f244d62bd911aa6642a86233ffa0"
> +, input_remapper_src_hash ? "sha256-llSgPwCLY34sAmDEuF/w2qeXdPFLLo1MIPBmbxwZZ3k="

Tried using it and it's also always the input rev to the fetcher, not the commit hash that gets used, so it doesn't give the right output for `COMMIT_HASH` further down.

If `leaveDotGit` worked that'd be a satisfactory solution but we can't use it either due to hashes not being stable.
