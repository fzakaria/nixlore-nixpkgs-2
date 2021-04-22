From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkPythonDerivation: validate propagatedBuildInputs and buildInputs use a matching python
Date: Thu, 22 Apr 2021 16:22:09 +0000
Message-ID: <120220.rc618553051@nixpkgs.nixlore.dev>
In-Reply-To: <120220.rc618550001@nixpkgs.nixlore.dev>
References: <120220@nixpkgs.nixlore.dev> <120220.rc618550001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120220#discussion_r618553051
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -104,6 +104,45 @@ else
> [...]
> +      of Python:
> +
> +          ${leftPadName name (drvName drv)} uses ${python}
> +          ${leftPadName (drvName drv) name} uses ${toString drv.pythonModule}
> +
> +      Suggestion: change ${name}'s ${attrName} to use a '${drvName drv}'
> +      built from the same version of Python${optionalLocation}.
> +    ''

Maybe have a list of possible solutions?

```
Possible solutions:
  * change ${name}'s ${attrName} to use a '${drvName drv}'
    built from the same version of Python${optionalLocation}.

  * move ${drvName drv} from ${attrName} to nativeBuildInputs.
```
