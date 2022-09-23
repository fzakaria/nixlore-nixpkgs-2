From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't find dual-function-keys package
Date: Fri, 23 Sep 2022 01:21:01 +0000
Message-ID: <192487.c1255707741@nixpkgs.nixlore.dev>
In-Reply-To: <192487@nixpkgs.nixlore.dev>
References: <192487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192487#issuecomment-1255707741
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah no, the problem is that in `all-packages.nix` the definition of `interception-tools-plugins` needs a `recurseIntoAttrs` to expose nested packages:

```diff
-  interception-tools-plugins = {
+  interception-tools-plugins = recurseIntoAttrs {
    caps2esc = callPackage ../tools/inputmethods/interception-tools/caps2esc.nix { };
    dual-function-keys = callPackage ../tools/inputmethods/interception-tools/dual-function-keys.nix { };
  };
```
