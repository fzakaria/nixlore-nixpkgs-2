From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] patchSourcetimePath(Bash|Csh|Fish|Posix): init; root: fix thisroot.* setxrd.*
Date: Fri, 22 Apr 2022 21:14:29 +0000
Message-ID: <169579.rc856571492@nixpkgs.nixlore.dev>
In-Reply-To: <169579.patch.912582db1593@nixpkgs.nixlore.dev>
References: <169579@nixpkgs.nixlore.dev> <169579.patch.912582db1593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169579#discussion_r856571492
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/root/default.nix b/pkgs/applications/science/misc/root/default.nix
> @@ -178,6 +195,54 @@ stdenv.mkDerivation rec {
> [...]
> +      done
> +    }
> +    patchCommandInplace "$out/bin/thisroot.sh" \
> +      "grep" "${gnugrep}/bin/grep" \
> +      "manpath" "${man}/bin/manpath" \
> +      "man" "${man}/bin/man" \
> +      "ps" "${procps}/bin/ps" \
> +      "sed" "${gnused}/bin/sed"

Is there a reason why
```bash
substituteInPlace "$out/bin/thisroot.sh" \
  --replace "grep" "${gnugrep}/bin/grep" \
  # ...
```
won't work?
