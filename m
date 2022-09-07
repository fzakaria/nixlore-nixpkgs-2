From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: c++ not working in mkShell with spaces in paths
Date: Wed, 07 Sep 2022 09:37:15 +0000
Message-ID: <177952.c1239151592@nixpkgs.nixlore.dev>
In-Reply-To: <177952@nixpkgs.nixlore.dev>
References: <177952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177952#issuecomment-1239151592
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

problem with file URL encoding: works only for file paths = is too specific

we should use a more generic solution, so back to
```sh
s="a b"
echo "$(printf '%q' "$s")" # escape
# a\ b

s="a b"
echo "${s@Q}" # quote, also when not needed
# 'a b'

# parse
echo "\"a a\" b\\ b 'c c'" | xargs printf 'arg: %s\n'
# arg: a a
# arg: b b
# arg: c c
# limitation: xargs breaks on "\"" and '\''
# but $(printf '%q' "$s") and ${s@Q} still work
echo "\"a \\\" a\"" | xargs printf 'arg: %s\n'
# xargs: unmatched double quote
s="\"a \\\" a\""; echo "${s@Q} $(printf '%q' "$s")" | xargs printf 'arg: %s\n'
# arg: "a \" a"
# arg: "a \" a"
echo "'c \\' c'" | xargs printf 'arg: %s\n'
# xargs: unmatched single quote
s="'c \\' c'"; echo "${s@Q} $(printf '%q' "$s")" | xargs printf 'arg: %s\n'
# arg: 'c \' c'
# arg: 'c \' c'

# parse to array
readArrayString() {
    readarray -d '' "$1" < <(<<<"$2" xargs printf '%s\0')
}
x='1 1'
y='2 2'
s="$(printf '%q' "$x") ${y@Q}"
readArrayString a "$s"
[[ "${a[0]}" == '1 1' ]]
[[ "${a[1]}" == '2 2' ]]
```
this also solves the edge-case:
pass whitespace in strings to array variables like `configureFlags`.
in nix, these are beautiful arrays
```nix
{
  configureFlags = [
    "a a"
    "b b"
  ];
}
```
but these strings are "overparsed" to
```
./configure a a b b
```
expected result:
```
./configure "a a" "b b"
```
