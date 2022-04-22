From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] patchSourcetimePath(Bash|Csh|Fish|Posix): init; root: fix thisroot.* setxrd.*
Date: Fri, 22 Apr 2022 22:03:34 +0000
Message-ID: <169579.rc856598953@nixpkgs.nixlore.dev>
In-Reply-To: <169579.rc856571492@nixpkgs.nixlore.dev>
References: <169579@nixpkgs.nixlore.dev> <169579.rc856571492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169579#discussion_r856598953
X-GitHub-Login: ShamrockLee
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

@veprbl I didn't thought about the order (which is roughly alphabetic) actually. In the `patchCommandInplace` bash function, I use four sed commands to simulate the regex lookaround and ensure that the whole word is being replaced.
