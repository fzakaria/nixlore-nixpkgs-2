From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: buildPythonPackage: perform tests in separate derivation
Date: Sat, 13 Jun 2020 22:18:02 +0000
Message-ID: <90240.rc439773409@nixpkgs.nixlore.dev>
In-Reply-To: <90240.patch.19d6066e8ed5@nixpkgs.nixlore.dev>
References: <90240@nixpkgs.nixlore.dev> <90240.patch.19d6066e8ed5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90240#discussion_r439773409
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -163,15 +157,42 @@ let
> [...]
> +      nativeBuildInputs = [
> +        self
> +      ] ++ lib.optionals (format == "setuptools") [
> +        # Longer-term we should get rid of this and require
> +        # users of this function to set the `installCheckPhase` or
> +        # pass in a hook that sets it.
> +        #setuptoolsCheckHook
> +      ] ++ checkInputs ++ propagatedBuildInputs;

it might be time to just drop this altogether, already commented it out:
```suggestion
      nativeBuildInputs = [
        self
      ] ++ checkInputs ++ propagatedBuildInputs;
```
