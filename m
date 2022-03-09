From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: please add package for gnu/stubs-32.h
Date: Wed, 09 Mar 2022 22:39:18 +0000
Message-ID: <163376.c1063450754@nixpkgs.nixlore.dev>
In-Reply-To: <163376@nixpkgs.nixlore.dev>
References: <163376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163376#issuecomment-1063450754
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How did you install it?

Loading it in a shell works just fine. If I have a file `a.c`
```
#include <gnu/stubs-32.h>

int main(){
}
```
and then
```
❯ nix-shell -p gcc glibc_multi
❯ gcc a.c
❯ 

```
however, if i just load gcc
```

❯ nix-shell -p gcc

❯ gcc a.c
a.c:1:10: fatal error: gnu/stubs-32.h: No such file or directory
    1 | #include <gnu/stubs-32.h>
      |          ^~~~~~~~~~~~~~~~
compilation terminated.
❯        
```
