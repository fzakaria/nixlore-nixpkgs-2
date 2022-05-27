From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] libreoffice: add update script and 7.2.5 -> 7.3.3
Date: Fri, 27 May 2022 00:42:50 +0000
Message-ID: <174578.rc883187562@nixpkgs.nixlore.dev>
In-Reply-To: <174578.rc882014813@nixpkgs.nixlore.dev>
References: <174578@nixpkgs.nixlore.dev> <174578.rc882014813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174578#discussion_r883187562
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/libreoffice/darwin/darwin.nix b/pkgs/applications/office/libreoffice/darwin/darwin.nix
> @@ -0,0 +1,84 @@
> [...]
> +        set -o nounset
> +        set -o pipefail
> +
> +        # reset version first so that both platforms are always updated and in sync
> +        update-source-version libreoffice 0 ${nullHash} --system=aarch64-darwin
> +        update-source-version libreoffice ${newVersion} ${newAarch64Sha256} --system=aarch64-darwin
> +        update-source-version libreoffice 0 ${nullHash} --system=x86_64-darwin
> +        update-source-version libreoffice ${newVersion} ${newX86_64Sha256} --system=x86_64-darwin

Then your update script is not great. Usually the version is updated and then the hash in the same run.
