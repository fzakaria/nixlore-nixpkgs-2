From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] key: init at 2.6.3
Date: Wed, 07 Oct 2020 10:03:34 +0000
Message-ID: <99761.rc500890952@nixpkgs.nixlore.dev>
In-Reply-To: <99761.rc500399625@nixpkgs.nixlore.dev>
References: <99761@nixpkgs.nixlore.dev> <99761.rc500399625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99761#discussion_r500890952
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/key/default.nix b/pkgs/applications/science/logic/key/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +, fetchurl
> +, unzip
> +, jdk
> +, ant
> +, jre
> +, makeWrapper
> +, runCommand
> +, key

The tricky bit is if you'd `pkgs.key.override x` and use it directly without inserting it into `pkgs` by means of an overlay, you'd have to do something like `let key = pkgs.key.override (x // { inherit key; }; in key`.

Instead, you could do

```
let gitRevision = # ...
    key = stdenv.mkDerivation rec {
      # ...
      passthru.tests.check-version = /* ... */;  # syntactically unchanged but uses the local binding
    }
in key
```
