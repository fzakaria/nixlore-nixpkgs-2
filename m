From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix: fixup sandbox dns resolution failure
Date: Thu, 09 Sep 2021 16:32:07 +0000
Message-ID: <137197.rc705510878@nixpkgs.nixlore.dev>
In-Reply-To: <137197.rc705493922@nixpkgs.nixlore.dev>
References: <137197@nixpkgs.nixlore.dev> <137197.rc705493922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137197#discussion_r705510878
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nix-fetch.nix b/nixos/tests/nix-fetch.nix
> @@ -0,0 +1,110 @@
> [...]
> +
> +    with subtest("nix-build can lookup dns and fetch data"):
> +        client.succeed("""
> +          nix-build -E 'derivation {
> +              builder = "builtin:fetchurl";
> +
> +              # New-style output content requirements.
> +              outputHash = "0ix4jahrkll5zg01wandq78jw3ab30q4nscph67rniqg5x7r0j59";

this only run in the test environment and this is the hash of hello world:
```
$ nix-hash --type sha256 --to-base32 $(echo 'hello world' | sha256sum | cut -d ' ' -f 1)
0ix4jahrkll5zg01wandq78jw3ab30q4nscph67rniqg5x7r0j59
```

The file is created line 37.
