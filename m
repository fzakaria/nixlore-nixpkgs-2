From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.devpi-*: updates & broken test
Date: Sun, 13 Dec 2026 17:15:49 +0000
Message-ID: <584100.rc4905232368@nixpkgs.nixlore.dev>
In-Reply-To: <584100.patch.47981bd86a80@nixpkgs.nixlore.dev>
References: <584100@nixpkgs.nixlore.dev> <584100.patch.47981bd86a80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584100#discussion_r4905232368
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213171549.ElbubwEQXhPtlKTSPfyx_pVGzvF8jhKcxkSHJrLndcc@z>

> diff --git a/pkgs/by-name/de/devpi-client/package.nix b/pkgs/by-name/de/devpi-client/package.nix
> @@ -69,14 +69,20 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
>  
>    pythonImportsCheck = [ "devpi" ];
>  
> -  passthru.updateScript = nix-update-script { };
> +  passthru.updateScript = nix-update-script {
> +    extraArgs = [

Add `passthru.skipBulkUpdate = true;` above the update script.
