From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart: support x86_64-darwin platform
Date: Fri, 27 Nov 2020 02:37:31 +0000
Message-ID: <105109.r539676818@nixpkgs.nixlore.dev>
In-Reply-To: <105109@nixpkgs.nixlore.dev>
References: <105109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105109#pullrequestreview-539676818
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

On darwin, tested (2.7.2 only):

```
$ echo "void main() { print('Hello, world'); }" > /tmp/helloworld.dart 
$ ./result/bin/dart /tmp/helloworld.dart 
Hello, world                          
$ ./result/bin/dart2native /tmp/helloworld.dart 
Generated: /tmp/helloworld.exe        
$ file /tmp/helloworld.exe                                                                                                                                                                                                                                                                                                                          
/tmp/helloworld.exe: Mach-O 64-bit executable x86_64
$ /tmp/helloworld.exe          
Hello, world
$ ./result/bin/dart2js /tmp/helloworld.dart                                                                                                                                                                                                                                                                                                         
Compiled 7,768,796 characters Dart to 11,800 characters JavaScript in 0.34 seconds
$ nix run -f . nodejs -c node ./out.js
Hello, world
```

LG

Reviewed-by: lukegb <lukegb@users.noreply.github.com>
