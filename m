From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jruby: build it from source
Date: Tue, 06 Apr 2021 18:21:16 +0000
Message-ID: <116758.rc608081688@nixpkgs.nixlore.dev>
In-Reply-To: <116758.patch.739df9658847@nixpkgs.nixlore.dev>
References: <116758@nixpkgs.nixlore.dev> <116758.patch.739df9658847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116758#discussion_r608081688
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/jruby/default.nix b/pkgs/development/interpreters/jruby/default.nix
> @@ -1,67 +1,115 @@
> [...]
> +      lines=$(find $out -type f \
> +        -name '*.lastUpdated' -or \
> +        -name resolver-status.properties -or \
> +        -name _remote.repositories | wc -l)
> +      if [ $lines -ne 0 ]; then
> +        echo "Failed to delete files that cause output hash to change"
> +        exit 1
> +      fi

This was super annoying.
Originally the `find` command looked something like this:

```
find $out -type f \
        -name '*.lastUpdated' -or \
        -name resolver-status.properties -or \
        -name _remote.repositories
        -delete
```

That was in fact not deleting the files though... it was a bit of a head scratcher.
