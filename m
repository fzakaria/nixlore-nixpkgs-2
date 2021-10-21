From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] patchutils: add 0.4.2 variant + remove meta.executable + enable tests + fix inter-dependencies by wrapping
Date: Thu, 21 Oct 2021 21:52:13 +0000
Message-ID: <141567.rc734070898@nixpkgs.nixlore.dev>
In-Reply-To: <141567.rc734062974@nixpkgs.nixlore.dev>
References: <141567@nixpkgs.nixlore.dev> <141567.rc734062974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141567#discussion_r734070898
X-GitHub-Login: Artturin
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

no doublewrapping but i'll switch to a list of the files that need to be wrapped as there are some binaries that are symlinked to other binaries and so use argv0 to select what to run(i think)
