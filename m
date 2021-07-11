From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup.sh: fix faulty array inclusion condition
Date: Sun, 11 Jul 2021 02:23:05 +0000
Message-ID: <129903.rc667409975@nixpkgs.nixlore.dev>
In-Reply-To: <129903.rc667409476@nixpkgs.nixlore.dev>
References: <129903@nixpkgs.nixlore.dev> <129903.rc667409476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129903#discussion_r667409975
X-GitHub-Login: happysalada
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

I did a quick test with
```
array=(one two three)
elementRef=two
ref=array
for el in "${!ref:-}[@]"; do
    echo "el: $el"
    if [[ "$el" = "$elementRef" ]]; then
        echo "success"
        return 0
    fi
done
```

I understand that I might be missing something here. If you have another test case that you feel fits better the situation, I'm interested. Otherwise feel free to ignore this PR if you think it's not useful.
