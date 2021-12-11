From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: separate assignment and export
Date: Sat, 11 Dec 2021 17:12:35 +0000
Message-ID: <150272.c991716193@nixpkgs.nixlore.dev>
In-Reply-To: <150272@nixpkgs.nixlore.dev>
References: <150272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150272#issuecomment-991716193
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean, paying sufficient attention to the evaluation order leads to a much simpler correct implementation without resorting to `printf %q`.

```bash
exportAppend() {
    local ref="$1"
    local append="$2"
    eval "$ref=\"\${$ref:-}\$append\""
    export "$ref"
}
```

(But I still don’t buy the clarity advantage. Any confusion that might purportedly have been caused by `export x+=y` is magnified many times by replacing it with a custom function using a hairy `eval`.)
