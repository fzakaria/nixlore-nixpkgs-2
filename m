From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tpm2: fix unconfigured fapi-config.json
Date: Sun, 09 Jul 2023 07:32:21 +0000
Message-ID: <240800.rc1257430119@nixpkgs.nixlore.dev>
In-Reply-To: <240800.patch.6b23b47ea239@nixpkgs.nixlore.dev>
References: <240800@nixpkgs.nixlore.dev> <240800.patch.6b23b47ea239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240800#discussion_r1257430119
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/tpm2.nix b/nixos/modules/security/tpm2.nix
> @@ -139,17 +140,21 @@ in {
> [...]
> +        tctiStr = "${cfg.tctiEnvironment.interface}:${tctiOption}";
> +      in lib.mkIf cfg.tctiEnvironment.enable {
> +        TPM2TOOLS_TCTI = tctiStr;
> +        TPM2_PKCS11_TCTI = tctiStr;
> +        TSS2_FAPICONF = pkgs.runCommand "fapi-config.json" { } ''
> +          cp ${pkgs.tpm2-tss}/etc/tpm2-tss/fapi-config.json $out
> +          sed -i 's|/nix/store/[^/]*/var|/var|' $out
> +          sed -i 's|"tcti":.*$|"tcti": "${tctiStr}",|' $out

Might be better to use `jq` to edit the `fapi-config.json`? It would make this a little more robust to possible changes in the upstream file, and ensure the output is well-formatted JSON.
