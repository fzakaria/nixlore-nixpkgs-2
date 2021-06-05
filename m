From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hunspell-dicts: add Dutch dictionary
Date: Sat, 05 Jun 2021 16:07:07 +0000
Message-ID: <125729.rc646007354@nixpkgs.nixlore.dev>
In-Reply-To: <125729.patch.7d042430429e@nixpkgs.nixlore.dev>
References: <125729@nixpkgs.nixlore.dev> <125729.patch.7d042430429e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125729#discussion_r646007354
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hunspell/dictionaries.nix b/pkgs/development/libraries/hunspell/dictionaries.nix
> @@ -784,4 +785,39 @@ in rec {
> [...]
> +      mv nl.dic nl_NL.dic
> +      '';
> +
> +    dictFileName = "nl_NL";
> +    readmeFile = "README.md";
> +
> +    postInstall = ''
> +      install -Dm644 LICENSE.txt "$out/share/licenses/${name}/LICENSE.txt"

```suggestion
      install -Dm644 LICENSE.txt "$out/share/licenses/${pname}/LICENSE.txt"
```

Also we don't need to do this. You can query the license via the package manager.
