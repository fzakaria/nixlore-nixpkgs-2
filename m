From: "jleightcap" <jleightcap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcj: fix compiler
Date: Wed, 07 Jun 2023 14:50:05 +0000
Message-ID: <236396.c1580985843@nixpkgs.nixlore.dev>
In-Reply-To: <236396@nixpkgs.nixlore.dev>
References: <236396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236396#issuecomment-1580985843
X-GitHub-Login: jleightcap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing:
```nix
with import <nixpkgs> { };

runCommandNoCC "gjc-test" {
  buildInputs = [ gcj ];
  file = writeText "HelloWorld.java" ''
    public class HelloWorld {
      public static void main(String [] args) {
        System.out.println("Hello");
      }
    }
  '';
} ''
  cp $file HelloWorld.java
  gcj --main=HelloWorld -o hello HelloWorld.java
  install -Dm555 ./hello "$out"
''
```
