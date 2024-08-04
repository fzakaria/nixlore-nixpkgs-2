From: "nuwawa" <nuwawa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hashlink: add haxelib library to output
Date: Sun, 04 Aug 2024 21:51:42 +0000
Message-ID: <257628.c2267737144@nixpkgs.nixlore.dev>
In-Reply-To: <257628@nixpkgs.nixlore.dev>
References: <257628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257628#issuecomment-2267737144
X-GitHub-Login: nuwawa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could this be merged, please? 
I'm able to build native executable with this PR.

```console
$ cat Main.hx
class Main {
    static public function main():Void {
        trace("Hello World");
    }
}

$ nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/pull/257628/head.tar.gz \
  -p haxe hashlink --pure --run '
    mkdir -p out &&
    haxe -hl out/main.c -main Main.hx &&
    gcc -O3 -o out/main -std=c11 -lm -I out out/main.c -lhl
  '
Code generated in out/main.c automatic native compilation not yet implemented

$ ./out/main 
Main.hx:3: Hello World
```
