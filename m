From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deterministic-uname: init
Date: Sat, 14 Jan 2023 14:22:30 +0000
Message-ID: <210102.rc1070288295@nixpkgs.nixlore.dev>
In-Reply-To: <210102.patch.96ebc83053b1@nixpkgs.nixlore.dev>
References: <210102@nixpkgs.nixlore.dev> <210102.patch.96ebc83053b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210102#discussion_r1070288295
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/deterministic-uname/default.nix b/pkgs/build-support/deterministic-uname/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  # in os-specific/linux module packages
> +  # --replace '$(shell uname -r)' "${kernel.modDirVersion}" \
> +  # is a common thing to do.
> +  modDirVersion = if modDirVersion != "" then modDirVersion else "unknown";
> +
> +  meta = with lib; {
> +    description = "Print certain system information (hardcoded with <nixpkgs/lib/system> values)";

@ajs124 it's catching the <> here, it should be changed to `with lib/system values`
