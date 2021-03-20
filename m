From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.nbconvert: include templates in search paths
Date: Sat, 20 Mar 2021 10:11:49 +0000
Message-ID: <116937.rc598092175@nixpkgs.nixlore.dev>
In-Reply-To: <116937.rc597816475@nixpkgs.nixlore.dev>
References: <116937@nixpkgs.nixlore.dev> <116937.rc597816475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116937#discussion_r598092175
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nbconvert/default.nix b/pkgs/development/python-modules/nbconvert/default.nix
> @@ -30,6 +31,16 @@ buildPythonPackage rec {
> [...]
> +  patches = [
> +    ./templates.patch
> +  ];
> +
> +  postPatch = ''
> +    substituteAllInPlace ./nbconvert/exporters/templateexporter.py
> +  '';
> +

Indeed, that's what happens. Using this:

```
  patches = [
    (substituteAll {
      src = ./templates.patch;
      out = placeholder "out";
    })
  ];
```

I get the following line in the final output:

```
        root_dirs.append(os.path.join("/nix/store/nwvxx6bc870aj89p3vkwsrm5fp6xji2b-templates.patch", "share", "jupyter"))
```

So, indeed, it's not pointing to nbconvert but the patch.
