From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fsautocomplete: init at 0.58.2
Date: Sat, 24 Dec 2022 01:43:21 +0000
Message-ID: <206407.rc1056712444@nixpkgs.nixlore.dev>
In-Reply-To: <206407.patch.618b935c67a9@nixpkgs.nixlore.dev>
References: <206407@nixpkgs.nixlore.dev> <206407.patch.618b935c67a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206407#discussion_r1056712444
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/fsautocomplete/default.nix b/pkgs/development/tools/fsautocomplete/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    pname = "fsautocomplete";
> +    version = "0.58.2";
> +    src = emptyFile;
> +    inherit dotnet-sdk;
> +    nugetDeps = mkNugetDeps {
> +      name = pname;
> +      nugetDeps = { fetchNuGet }: [ (fetchNuGet { inherit pname version; sha256 = "sha256-xZFTxdD4ma5IlPZNqOSwJv/1ixicm21FY+WVS574QiI="; }) ];
> +

```suggestion
      nugetDeps = { fetchNuGet }: [
        (fetchNuGet { inherit pname version; sha256 = "sha256-xZFTxdD4ma5IlPZNqOSwJv/1ixicm21FY+WVS574QiI="; })
      ];
```
