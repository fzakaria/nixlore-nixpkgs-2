From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Allow linking Nginx modules dynamically
Date: Sat, 30 Sep 2023 19:50:33 +0000
Message-ID: <258260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258260
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Currently, Nginx allows linking modules only statically:

https://github.com/NixOS/nixpkgs/blob/d0efa70d8114756ca5aeb875b7f3cf6d61543d62/pkgs/servers/http/nginx/generic.nix#L117

However, Nginx doesn't have feature parity between static and dynamic modules. This means that modules that don't support static linking **don't work on NixOS**.

### Steps to reproduce

1. Apply a patch that reverts #173721 (see reasoning in https://github.com/NixOS/nixpkgs/issues/182935 )
2. Build Nginx with `opentracing` module
3. Try loading the module

Unless I'm missing something, you can't do that: https://github.com/opentracing-contrib/nginx-opentracing/issues/162
Interestingly, `nginx-otel` module that we don't have in Nixpkgs also can only be installed dynamically: https://github.com/nginxinc/nginx-otel/issues/9

## Technical details

Thankfully, the difference in how dynamic and static compiling is done is minimal. Static compilation uses [--add-module](https://www.nginx.com/resources/wiki/extending/compiling/), while dynamic compilation uses [--add-dynamic-module](https://www.nginx.com/resources/wiki/extending/converting/#compiling-dynamic) . I haven't verified if it works yet, but I'll run some tests and add an update in a few days unless someone beats me to it.

For the Nginx package, it only requires adding a new optional argument `dynamicModules` (similar to `modules`). For the Nginx NixOS module, it requires adding a new option or extending existing one.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/258260
