From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tvnamer: fix building on all platforms
Date: Wed, 15 Feb 2023 10:54:47 +0000
Message-ID: <215749.rc1106969073@nixpkgs.nixlore.dev>
In-Reply-To: <215749.patch.2b0ebb5909a6@nixpkgs.nixlore.dev>
References: <215749@nixpkgs.nixlore.dev> <215749.patch.2b0ebb5909a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215749#discussion_r1106969073
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tvnamer/default.nix b/pkgs/tools/misc/tvnamer/default.nix
> @@ -4,16 +4,20 @@
> 
>  let
>    python' = python3.override {
> -    packageOverrides = self: super: rec {
> +    packageOverrides = final: prev: rec {
>        # tvdb_api v3.1.0 has a hard requirement on requests-cache < 0.6
> -      requests-cache = super.requests-cache.overridePythonAttrs (super: rec {
> +      requests-cache = prev.requests-cache.overridePythonAttrs (o: rec {

```suggestion
      requests-cache = prev.requests-cache.overridePythonAttrs (oldAttrs: rec {
```
