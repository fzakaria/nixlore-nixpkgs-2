From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] step-kms-plugin: init at 0.7.0
Date: Tue, 07 Mar 2023 14:20:39 +0000
Message-ID: <219900.rc1127938103@nixpkgs.nixlore.dev>
In-Reply-To: <219900.rc1127270896@nixpkgs.nixlore.dev>
References: <219900@nixpkgs.nixlore.dev> <219900.rc1127270896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219900#discussion_r1127938103
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/step-kms-plugin/default.nix b/pkgs/tools/security/step-kms-plugin/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +, pkg-config
> +, pcsclite
> +, softhsm
> +, writeScriptBin }:
> +
> +let
> +  getScriptName = "get_softhsm_so_path";
> +  getSoftHSMsoPath = writeScriptBin getScriptName ''

Hard code the `module-path`? No, because it's a constructed (by the end user) URI that will change depending on the HSM used.. or various other user-specified params.
