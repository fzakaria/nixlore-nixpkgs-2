From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup.sh: fix faulty array inclusion condition
Date: Sun, 11 Jul 2021 03:31:03 +0000
Message-ID: <129903.c877735499@nixpkgs.nixlore.dev>
In-Reply-To: <129903@nixpkgs.nixlore.dev>
References: <129903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129903#issuecomment-877735499
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Forgot to say, but the smoke test here is
```
array=(one two three)
elementRef=two
emptyArray=()
varRef=array
declare -n ref="${varRef:-emptyArray}"
for el in "${ref[@]}"; do
    echo "el: $el"
    if [[ "$el" = "$elementRef" ]]; then
        echo "success"
        return 0
    fi
done
```

It complains about return, but it works with bash 4.4
