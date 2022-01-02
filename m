From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/*: split docs build
Date: Sun, 02 Jan 2022 17:14:34 +0000
Message-ID: <149532.rc777234432@nixpkgs.nixlore.dev>
In-Reply-To: <149532.patch.50954ad1c584@nixpkgs.nixlore.dev>
References: <149532@nixpkgs.nixlore.dev> <149532.patch.50954ad1c584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149532#discussion_r777234432
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/mergeJSON.py b/nixos/lib/make-options-doc/mergeJSON.py
> @@ -0,0 +1,86 @@
> [...]
> +        severity = "error" if warningsAreErrors else "warning"
> +        hasWarnings = True
> +        print(f"\x1b[1;31m{severity}: option {v.name} has no description\x1b[0m", file=sys.stderr)
> +        v.value['description'] = "This option has no description."
> +if hasWarnings and warningsAreErrors:
> +    print(
> +        "\x1b[1;31m" +
> +        "Treating warnings as errors. Set documentation.nixos.optionsDoc.warningsAreErrors " +

```suggestion
        "Treating warnings as errors. Set documentation.nixos.options.warningsAreErrors " +
```

`Doc` is redundant. Please rename both new options.
