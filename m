From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] step-kms-plugin: init at 0.7.0
Date: Tue, 07 Mar 2023 02:39:20 +0000
Message-ID: <219900.rc1127281068@nixpkgs.nixlore.dev>
In-Reply-To: <219900.rc1127270896@nixpkgs.nixlore.dev>
References: <219900@nixpkgs.nixlore.dev> <219900.rc1127270896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219900#discussion_r1127281068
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

When using the tool, you have to give it the path to the .so files: https://github.com/smallstep/step-kms-plugin#general-usage

I have an updated version that works with `opensc` too. Going to try and get all of the various HSMs added.
