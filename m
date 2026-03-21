From: "Wenir" <Wenir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling `fprintd` prevents authentication with password in graphical applications
Date: Sat, 21 Mar 2026 19:57:05 +0000
Message-ID: <171136.c4104193569@nixpkgs.nixlore.dev>
In-Reply-To: <171136@nixpkgs.nixlore.dev>
References: <171136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171136#issuecomment-4104193569
X-GitHub-Login: Wenir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed swaylock by swapping lines `^auth sufficient.*pam_fprintd` and `^auth sufficient.*pam_unix`



```nix
    environment.etc."pam.d/swaylock".target = "pam.d/swaylock_original";

    environment.etc."pam.d/swaylock_swapped" = {
      target = "pam.d/swaylock";
      source = pkgs.runCommand "swaylock_swapped" {} ''
        set -x
        cp ${config.environment.etc."pam.d/swaylock".source} $out

        fprintd_lines="$(grep -n '^auth sufficient.*pam_fprintd' $out | cut -d: -f1)"
        fprintd_count="$(echo "$fprintd_lines" | wc -l)"
        [ "$fprintd_count" -eq 1 ] || exit 1
        fprintd_line="$fprintd_lines"

        unix_lines="$(grep -n '^auth sufficient.*pam_unix' $out | cut -d: -f1)"
        unix_count="$(echo "$unix_lines" | wc -l)"
        [ "$unix_count" -eq 1 ] || exit 1
        unix_line="$unix_lines"

        # ensure lines are adjacent
        diff=$(( fprintd_line - unix_line ))
        [ "$diff" -eq -1 ] || exit 1

        fprintd_text="$(sed -n "''${fprintd_line}p" $out)"
        unix_text="$(sed -n "''${unix_line}p" $out)"

        sed -i "''${fprintd_line}s|.*|''${unix_text}|" $out
        sed -i "''${unix_line}s|.*|''${fprintd_text}|" $out
      '';
    };
```
