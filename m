From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup.sh: fix faulty array inclusion condition
Date: Sun, 11 Jul 2021 02:36:50 +0000
Message-ID: <129903.rc667411061@nixpkgs.nixlore.dev>
In-Reply-To: <129903.rc667409476@nixpkgs.nixlore.dev>
References: <129903@nixpkgs.nixlore.dev> <129903.rc667409476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129903#discussion_r667411061
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -372,9 +372,11 @@ findInputs() {
>      # so checking the array with "${!var}[@]" does not work
>      # check if $pkgs is in the var ref array
>      # TODO(@Ericson2314): Restore using associative array
> -    if [[ "${var}[*]" = *" $pkg "* ]]; then
> -        return 0
> -    fi
> +    for el in "${!var:-}[@]"; do

Running that outputs:

```
el: one[@]
```

So exactly *not* what it's supposed to do, it *should* do something like this:

```bash
array=(one two three)
elementRef=two
ref=array
refSlice="$ref[*]"
for el in "${!refSlice}"; do
  echo "el: $el"
  if [[ "$el" = "$elementRef" ]]; then
    echo "success"
    return 0
  fi
done
```

Output:

```
el: one two three
```
