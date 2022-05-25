From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] libreoffice: add update script and 7.2.5 -> 7.3.3
Date: Wed, 25 May 2022 19:16:39 +0000
Message-ID: <174578.rc882029635@nixpkgs.nixlore.dev>
In-Reply-To: <174578.rc882014813@nixpkgs.nixlore.dev>
References: <174578@nixpkgs.nixlore.dev> <174578.rc882014813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174578#discussion_r882029635
X-GitHub-Login: tricktron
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

@SuperSandro2000 How? I couldn't make it work with just:
`update-source-version libreoffice ${newVersion} ${newAarch64Sha256} --system=aarch64-darwin`
`update-source-version libreoffice ${newVersion} ${newX86_64Sha256} --system=x86_64-darwin`

because then the first call updates the version and the second call does nothing because the version is not newer.
