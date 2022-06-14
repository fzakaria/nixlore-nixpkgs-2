From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] setup.sh: verify that `find` is from findutils
Date: Tue, 14 Jun 2022 22:44:44 +0000
Message-ID: <177693.rc897380375@nixpkgs.nixlore.dev>
In-Reply-To: <177693.patch.3bee12d2d2e5@nixpkgs.nixlore.dev>
References: <177693@nixpkgs.nixlore.dev> <177693.patch.3bee12d2d2e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177693#discussion_r897380375
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -1022,6 +1022,15 @@ configurePhase() {
> [...]
>          done
>  
> +        # Make sure `find` is the full `find` from findutils, rather
> +        # than from busybox or some other implementation.  This is
> +        # analogous to `shellcheck shell=bash` at the top of this
> +        # file.
> +        if (( $(find --version | grep -q 'GNU findutils') != 0 )); then
> +            echo 'the find in $PATH is not findutils'

```suggestion
            echo 'The find contained in $PATH is not the GNU variant from the findutils package.'
```
We should give some more explanation to easily convey what the problem is.
