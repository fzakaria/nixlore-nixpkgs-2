From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/i2pd: refactor with freeformed submodule (RFC42)
Date: Mon, 26 Jan 2026 23:16:44 +0000
Message-ID: <225601.rc2729636657@nixpkgs.nixlore.dev>
In-Reply-To: <225601.patch.42ddd277fbe4@nixpkgs.nixlore.dev>
References: <225601@nixpkgs.nixlore.dev> <225601.patch.42ddd277fbe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225601#discussion_r2729636657
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
> @@ -389,25 +449,85 @@ in
> [...]
>          serviceConfig = {
>            User = "i2pd-dyn";
>            DynamicUser = true;
>            StateDirectory = [ "i2pd" ];
> +
> +          # Load credentials
> +          LoadCredential = forEach credentials (cred: "${cred.id}:${cred.path}");
> +          ExecStartPre = "${pkgs.writeShellScriptBin "i2pd-load-credentials" loadCredentialsScript}/bin/i2pd-load-credentials ${escapeShellArgs loadCredentialsScriptArgs}";

Nit: I'd make this line shorter by using making the script declared above simply the path to the script right away.
