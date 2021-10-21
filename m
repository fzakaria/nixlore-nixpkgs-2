From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] patchutils: add 0.4.2 variant + remove meta.executable + enable tests + fix inter-dependencies by wrapping
Date: Thu, 21 Oct 2021 21:35:52 +0000
Message-ID: <141567.rc734062974@nixpkgs.nixlore.dev>
In-Reply-To: <141567.patch.0db6ad7fc172@nixpkgs.nixlore.dev>
References: <141567@nixpkgs.nixlore.dev> <141567.patch.0db6ad7fc172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141567#discussion_r734062974
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/patchutils/generic.nix b/pkgs/tools/text/patchutils/generic.nix
> @@ -11,18 +11,34 @@ stdenv.mkDerivation rec {
> [...]
> -  doCheck = false; # fails
> +  # The different tools depend on each other, for example `splitdiff` calls
> +  # `lsdiff`.
> +  postInstall = ''
> +    for bin in $out/bin/*; do
> +      wrapProgram "$bin" \
> +        --prefix PATH : "$out/bin"
> +    done

Is that double wrapping? The files created in $out are considered by for in if they come after the current file IIRC.
