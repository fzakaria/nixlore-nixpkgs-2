From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Wed, 21 Dec 2022 20:08:52 +0000
Message-ID: <192285.rc1054800702@nixpkgs.nixlore.dev>
In-Reply-To: <192285.patch.a6f1bae94614@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev> <192285.patch.a6f1bae94614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#discussion_r1054800702
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/akkoma/default.nix b/pkgs/servers/akkoma/default.nix
> @@ -0,0 +1,218 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-Apt+6nI4zOCyRb5msPt5UF9vyaendyaOjrYBMl0DqRY=";
> +  };
> +
> +  postPatch = ''
> +    # Correct version number and remove dependency on OS_Mon
> +    sed -E -i \
> +      -e 's/(version\(")\d+\.\d+\.\d+("\))/\1${version}\2/' \

```suggestion
      -e 's/(version\(")[[:digit:]]+\.[[:digit:]]+\.[[:digit:]]+("\))/\1${version}\2/' \
```

sed doesn't have the `\d` class, but does have `[[:digit:]]`:

```shell-session
$ echo 'version: version("3.5.10"),' | sed -E -e 's/(version\(")\d\.\d\.\d("\))/\1XXXX\2/'
version: version("3.5.10"),
$ echo 'version: version("3.5.10"),' | sed -E -e 's/(version\(")[[:digit:]]+\.[[:digit:]]+\.[[:digit:]]+("\))/\1XXXX\2/'
version: version("XXXX"),
```
