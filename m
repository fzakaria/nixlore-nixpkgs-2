From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s0ix-selftest-tool: init at 2022-11-04
Date: Fri, 03 Feb 2023 05:14:45 +0000
Message-ID: <214238.rc1095362772@nixpkgs.nixlore.dev>
In-Reply-To: <214238.patch.83838cf7b75a@nixpkgs.nixlore.dev>
References: <214238@nixpkgs.nixlore.dev> <214238.patch.83838cf7b75a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214238#discussion_r1095362772
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/s0ix-selftest-tool/default.nix b/pkgs/tools/system/s0ix-selftest-tool/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +    rev = "1b6db3c3470a3a74b052cb728a544199661d18ec";
> +    hash = "sha256-w97jfdppW8kC8K8XvBntmkfntIctXDQCWmvug+H1hKA=";
> +  };
> +
> +  # don't use the bundled turbostat binary
> +  patchPhase = ''
> +    rm turbostat
> +    substituteInPlace s0ix-selftest-tool.sh --replace '"$DIR"/turbostat' 'turbostat'

Better not override entire phases, just do this in `postPatch`
