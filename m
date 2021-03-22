From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] one-password-cli: init at 1.8.0
Date: Mon, 22 Mar 2021 14:41:47 +0000
Message-ID: <117234.rc598777623@nixpkgs.nixlore.dev>
In-Reply-To: <117234.patch.f7febb54f35f@nixpkgs.nixlore.dev>
References: <117234@nixpkgs.nixlore.dev> <117234.patch.f7febb54f35f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117234#discussion_r598777623
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/one-password-cli/default.nix b/pkgs/tools/security/one-password-cli/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +  pname = "one-password";
> +  version = "1.8.0";
> +
> +  nativeBuildInputs = [ autoPatchelfHook ];
> +
> +  src = fetchzip {
> +    url = "https://cache.agilebits.com/dist/1P/op/pkg/v${version}/op_${kernelName}_${archName}_v${version}.zip";
> +    sha256 = "1651ricswsdq9yi742k4403qar7cvfc2glr4wr2glga7f891spax";

There are multiple URLs based on the architecture, but only one checksum? This should also be defined in a map.
