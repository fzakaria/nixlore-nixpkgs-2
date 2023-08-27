From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] feat: add aspect-cli 5.5.4 derivation
Date: Sun, 27 Aug 2023 20:46:02 +0000
Message-ID: <251557.rc1306720509@nixpkgs.nixlore.dev>
In-Reply-To: <251557.patch.bc6cfc54e69e@nixpkgs.nixlore.dev>
References: <251557@nixpkgs.nixlore.dev> <251557.patch.bc6cfc54e69e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251557#discussion_r1306720509
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/aspect-cli/default.nix b/pkgs/development/tools/aspect-cli/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  }.${stdenv.hostPlatform.system} or (throw "unsupported system ${stdenv.hostPlatform.system}");
> +in
> +stdenv.mkDerivation rec {
> +  pname = "aspect-cli";
> +  version = "5.5.4";
> +
> +  src = fetchurl {
> +    inherit sha256;

```suggestion
  hash = {
    x86_64-linux = "sha256-ZCmy+4jyEzrto8R9kE7tNDoy9Pq/lVjkR6dZHMyK5AE=";
    aarch64-linux = "sha256-qEl9ch4qNNtNniyZM56dr7jtxUD8ZqKq1mxbkl7ISfw=";
    x86_64-darwin = "sha256-vsBOYhvXmEg7tOIxkDigLOu9G2jUjqg9rB4B/L7bd64=";
    aarch64-darwin = "sha256-YI2kOHkQ1FF/Y8EWF/H8dPwnrSkjwqWfOtDrd3gdVtY=";
  }.${stdenv.hostPlatform.system} or (throw "unsupported system ${stdenv.hostPlatform.system}");
in
stdenv.mkDerivation rec {
  pname = "aspect-cli";
  version = "5.5.4";

  src = fetchurl {
    inherit hash;
```
