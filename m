From: "N4CH723HR3R" <N4CH723HR3R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/i2pd: refactor with freeformed submodule (RFC42)
Date: Tue, 27 Jan 2026 16:03:10 +0000
Message-ID: <225601.rc2732740085@nixpkgs.nixlore.dev>
In-Reply-To: <225601.patch.42ddd277fbe4@nixpkgs.nixlore.dev>
References: <225601@nixpkgs.nixlore.dev> <225601.patch.42ddd277fbe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225601#discussion_r2732740085
X-GitHub-Login: N4CH723HR3R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
> @@ -7,783 +7,565 @@
> [...]
> +        serviceConfig = {
> +          User = "i2pd-dyn";
> +          DynamicUser = true;
> +          StateDirectory = [ "i2pd" ];
> +
> +          # Load credentials
> +          LoadCredential = forEach credentials (cred: "${cred.id}:${cred.path}");
> +          ExecStartPre = "${pkgs.writeShellScriptBin "i2pd-load-credentials" loadCredentialsScript}/bin/i2pd-load-credentials ${escapeShellArgs loadCredentialsScriptArgs}";

```suggestion
          ExecStartPre = "${pkgs.writeShellScript "i2pd-load-credentials" loadCredentialsScript} ${escapeShellArgs loadCredentialsScriptArgs}";
```
