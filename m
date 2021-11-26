From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ueforth: init
Date: Fri, 26 Nov 2021 02:06:57 +0000
Message-ID: <146235.rc757187995@nixpkgs.nixlore.dev>
In-Reply-To: <146235.rc750872474@nixpkgs.nixlore.dev>
References: <146235@nixpkgs.nixlore.dev> <146235.rc750872474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146235#discussion_r757187995
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/ueforth/default.nix b/pkgs/development/interpreters/ueforth/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  postUnpack = ''
> +    sourceRoot=$sourceRoot/ueforth
> +  '';
> +
> +  patchPhase = ''
> +    sed -i 's_/usr/bin/env nodejs_${nodejs}/bin/node_' **/*.js
> +    sed -i 's_/usr/bin/env python_${python}/bin/python_' **/*.py

Hm so the alternative would be something like

```sh
find . -name "*.js" -exec substituteInPlace {} --replace "/usr/bin/env nodejs" "..." \;
```

or even since substituteInPlace is probably a shell function

```sh
for f in $(find ...)
 do substituteInPlace ...
done
```

wouldn't that be less readable than the sed call?
