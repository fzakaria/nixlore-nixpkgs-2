From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pidgin: put packages in a different scope
Date: Sun, 16 Jul 2023 00:15:14 +0000
Message-ID: <243679.rc1264586821@nixpkgs.nixlore.dev>
In-Reply-To: <243679.patch.900215ca9159@nixpkgs.nixlore.dev>
References: <243679@nixpkgs.nixlore.dev> <243679.patch.900215ca9159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243679#discussion_r1264586821
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pidgin/default.nix b/pkgs/applications/networking/instant-messengers/pidgin/default.nix
> @@ -1,99 +1,150 @@
> [...]
> +    in lib.optionalString doInstallCheck ''
> +      for f in "''${!outputBin}"/bin/{${binsToTest}}; do
> +        echo "Testing: $f --help"
> +        "$f" --help
> +      done
> +    '';
> +
> +    passthru = rec {

```suggestion
    passthru = {
```
