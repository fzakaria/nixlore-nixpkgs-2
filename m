From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: improve update_installed_exts.sh
Date: Tue, 14 Mar 2023 00:26:41 +0000
Message-ID: <192849.rc1134745862@nixpkgs.nixlore.dev>
In-Reply-To: <192849.patch.bc9118507cf7@nixpkgs.nixlore.dev>
References: <192849@nixpkgs.nixlore.dev> <192849.patch.bc9118507cf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192849#discussion_r1134745862
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/update_installed_exts.sh b/pkgs/applications/editors/vscode/extensions/update_installed_exts.sh
> @@ -3,7 +3,11 @@
> [...]
>  set -eu -o pipefail
>  
> -# can be added to your configuration with the following command and snippet:
> +# Optional EXCLUDE env var can be set to a string with a space-separated list
> +# of extensions to exclude from the output, e.g.:
> +# $ EXCLUDE="pub1.foo pub2.bar" ./update_installed_exts.sh
> +#
> +# Can be added to your configuration with the following command and snippet:

If this is piped anyway, wouldn't it be easier to just use grep to filter?
