From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bring gnat6 back
Date: Fri, 14 Apr 2023 17:50:42 +0000
Message-ID: <225191.rc1167132055@nixpkgs.nixlore.dev>
In-Reply-To: <225191.patch.ad003f41c1f6@nixpkgs.nixlore.dev>
References: <225191@nixpkgs.nixlore.dev> <225191.patch.ad003f41c1f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225191#discussion_r1167132055
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gnat-bootstrap/default.nix b/pkgs/development/compilers/gnat-bootstrap/default.nix
> @@ -70,23 +89,29 @@ stdenv.mkDerivation rec {
> [...]
> +    # hardcoded execvp("/usr/bin/sed", ...) call, but /usr/bin/sed isn't
> +    # available in the Nix Darwin stdenv.  Fortunately, execvp() will search the
> +    # PATH environment variable for the executable if its first argument does not
> +    # contain a slash, so we can just change the string to "sed" and zero the
> +    # other bytes.
> +    if [[ -f libexec/gcc/${upstreamTriplet}/${gccVersion}/install-tools/fixincl ]]; then
> +      sed -i "s,/usr/bin/sed,sed\x00\x00\x00\x00\x00\x00\x00\x00\x00," libexec/gcc/${upstreamTriplet}/${gccVersion}/install-tools/fixincl
> +    fi

```suggestion
  ''
  # The included fixincl binary that is called during header fixup has a
  # hardcoded execvp("/usr/bin/sed", ...) call, but /usr/bin/sed isn't
  # available in the Nix Darwin stdenv.  Fortunately, execvp() will search the
  # PATH environment variable for the executable if its first argument does not
  # contain a slash, so we can just change the string to "sed" and zero the
  # other bytes.
  + lib.optionalString (majorVersion > 4) ''
     sed -i "s,/usr/bin/sed,sed\x00\x00\x00\x00\x00\x00\x00\x00\x00," libexec/gcc/${upstreamTriplet}/${gccVersion}/install-tools/fixincl
  '' + ''
```

This avoids rebuilds for gnat>4 and keeps the comment outside of the derivation (so changes to the comment in the future won't trigger rebuilds).
