From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mutt: 2.2.5 -> 2.2.6
Date: Fri, 01 Jul 2022 18:08:33 +0000
Message-ID: <179820.rc912162371@nixpkgs.nixlore.dev>
In-Reply-To: <179820.patch.b35a0fcd8985@nixpkgs.nixlore.dev>
References: <179820@nixpkgs.nixlore.dev> <179820.patch.b35a0fcd8985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179820#discussion_r912162371
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/mutt/default.nix b/pkgs/applications/networking/mailreaders/mutt/default.nix
> @@ -87,6 +88,20 @@ stdenv.mkDerivation rec {
> [...]
>    '';
>  
> +  passthru = {
> +    updateScript = writeScript "update-mutt" ''
> +      #!/usr/bin/env nix-shell
> +      #!nix-shell -i bash -p curl pcre common-updater-scripts
> +
> +      set -eu -o pipefail

```suggestion
      set -euo pipefail
```
