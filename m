From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] adoptopenjdk-bin, graalvm8-ce, graalvm11-ce, zulu, zulu8: link jni_md.h to include folder
Date: Sat, 13 Feb 2021 07:01:13 +0000
Message-ID: <110567.c778574275@nixpkgs.nixlore.dev>
In-Reply-To: <110567@nixpkgs.nixlore.dev>
References: <110567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110567#issuecomment-778574275
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`rJava` is built successfully. Try this:
```
nix-build -I nixpkgs=. -o rJava -E "let pkgs = (import <nixpkgs> { config = {packageOverrides = pkgs: {jdk = pkgs.zulu8; jdk8 = pkgs.zulu8;};};}); in pkgs.rPackages.rJava"
```
