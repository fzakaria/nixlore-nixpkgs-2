From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: makeBinaryWrapper: Variable expansion at runtime
Date: Thu, 12 May 2022 01:13:03 +0000
Message-ID: <172583.c1124427700@nixpkgs.nixlore.dev>
In-Reply-To: <172583@nixpkgs.nixlore.dev>
References: <172583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172583#issuecomment-1124427700
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Starting point for wordexp input parser/validator written in bash:
```bash
validate_wordexp_input() {
  local input
  input=$1

  while [ "${#input}" -gt 0 ]; do
    case "$input" in
      # Unspecified behaviour
      $'$@'*)  return 1;; # Unspecified behaviour
      $'$*'*)  return 1;; # Unspecified behaviour
      $'$#'*)  return 1;; # Unspecified behaviour
      $'$?'*)  return 1;; # Unspecified behaviour
      $'$-'*)  return 1;; # Unspecified behaviour
      $'$$'*)  return 1;; # Unspecified behaviour
      $'$!'*)  return 1;; # Unspecified behaviour
      $'$0'*)  return 1;; # Unspecified behaviour
      
      # Bad characters
      $'\n'*)  return 2;; # WRDE_BADCHAR
      $'|'*)   return 2;; # WRDE_BADCHAR
      $'&'*)   return 2;; # WRDE_BADCHAR
      $';'*)   return 2;; # WRDE_BADCHAR
      $'<'*)   return 2;; # WRDE_BADCHAR
      $'>'*)   return 2;; # WRDE_BADCHAR
      $'('*)   return 2;; # WRDE_BADCHAR
      $')'*)   return 2;; # WRDE_BADCHAR
      $'{'*)   return 2;; # WRDE_BADCHAR
      $'}'*)   return 2;; # WRDE_BADCHAR

      # More complex parsing
      $'\\'*)  input=$(parse_backslash "$input") || return $? ;;
      $'$'*)   input=$(parse_dollars "$input")   || return $? ;;
      $'`'*)   input=$(parse_backtick "$input")  || return $? ;;
      $'"'*)   input=$(parse_dquote "$input")    || return $? ;;
      $'\''*)  input=$(parse_squote "$input")    || return $? ;;
      $'~'*)   input=$(parse_tilde "$input")     || return $? ;;
      $'*'*)   input=$(parse_glob "$input")      || return $? ;;
      $'['*)   input=$(parse_glob "$input")      || return $? ;;
      $'?'*)   input=$(parse_glob "$input")      || return $? ;;
      *)       input="${input:1}";;
    esac
  done
}
```
Possible errors from wordexp:
- `WRDE_BADCHAR` (build time)
- `WRDE_BADVAL` (runtime only, if `WRDE_UNDEF` flag is set)
- `WRDE_CMDSUB` (build time, if `WRDE_NOCMD` flag is set)
- `WRDE_NOSPACE` (runtime only)
- `WRDE_SYNTAX` (build time)

Note that `WRDE_NOSPACE` is an out of memory error, so this can't be detected at build-time. `WRDE_BADVAL` also can't be detected at build time since it happens when you disallow missing variables and a variable is missing. All the other errors should be possible to detect at build time.
