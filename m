From: "polynomialspace" <polynomialspace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hugo: broken = stdenv.isDarwin -> stdenv.isDarwin && stdenv.isx86_64
Date: Tue, 31 May 2022 22:27:41 +0000
Message-ID: <175653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175653
X-GitHub-Login: polynomialspace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
In [37c633f](https://github.com/polynomialspace/nixpkgs/commit/37c633f7ae518456af1f3064bd5c386e2de92c37), several packages were marked broken on stdenv.Darwin, some of which seem to be broken specifically due to the older SDK used for x86_64-darwin. This is one of those packages, and in this case specifically, go1.17 [dropped support for 10.12](https://go.dev/doc/go1.17#ports) last year.
  
 Related: [NixOS#169478](https://github.com/NixOS/nixpkgs/issues/169478), [NixOS#101229](https://github.com/NixOS/nixpkgs/issues/101229), #173671
  
 ###### Things done
 * Built on platform(s)
    
   * [ ]  x86_64-linux
   * [ ]  aarch64-linux
   * [ ]  x86_64-darwin
   * [x]  aarch64-darwin
 * [x]  Tested basic functionality of all binary files (usually in `./result/bin/`)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/175653
base-commit: 77638de1fd90edbb7e6fb3cec2866e7328a82660
