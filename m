From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virt-manager: add tests
Date: Thu, 20 May 2021 17:39:04 +0000
Message-ID: <123802.c845324257@nixpkgs.nixlore.dev>
In-Reply-To: <123802@nixpkgs.nixlore.dev>
References: <123802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123802#issuecomment-845324257
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting it in `preCheck` will have the same effect.

On Thu, May 20 2021 at 10:28:28 -0700, superherointj 
***@***.***> wrote:
> @superherointj commented on this pull request.
> 
> In pkgs/applications/virtualization/virt-manager/default.nix:
> 
> > @@ -53,8 +54,14 @@ python3Packages.buildPythonApplication rec {
>      gappsWrapperArgs+=(--prefix PATH : "${makeBinPath [ cpio 
> e2fsprogs file findutils gzip ]}")
>    '';
> 
> -  # Failed tests
> -  doCheck = false;
> +  checkInputs = [ pytest cpio cdrtools ];
> If I'm not using checkPhase, how am I going to define the variable 
> HOME only for checkPhase?
>  I think HOME="."; on derivation object would be global to all phases.
> 
> —
> You are receiving this because you commented.
> Reply to this email directly, view it on GitHub, or unsubscribe.
>
