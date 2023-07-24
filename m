From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scilla: 1.2.4 -> 1.2.7
Date: Mon, 24 Jul 2023 02:43:43 +0000
Message-ID: <243596.rc1271668084@nixpkgs.nixlore.dev>
In-Reply-To: <243596.rc1264551635@nixpkgs.nixlore.dev>
References: <243596@nixpkgs.nixlore.dev> <243596.rc1264551635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243596#discussion_r1271668084
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/scilla/default.nix b/pkgs/tools/security/scilla/default.nix
> @@ -5,16 +5,25 @@
> [...]
> +  checkFlags =
> +    let
> +      skippedTests = [
> +        # Network access required
> +        "TestIPToHostname"
> +      ];
> +    in
> +    [ "-skip" "${builtins.concatStringsSep "|" skippedTests}" ];

This will make it easier to add more test cases.
