From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages: don't depend on contextlib2
Date: Sun, 05 Feb 2023 10:49:57 +0000
Message-ID: <214700.rc1096662817@nixpkgs.nixlore.dev>
In-Reply-To: <214700.patch.feb549ff50c8@nixpkgs.nixlore.dev>
References: <214700@nixpkgs.nixlore.dev> <214700.patch.feb549ff50c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214700#discussion_r1096662817
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/schema/default.nix b/pkgs/development/python-modules/schema/default.nix
> @@ -19,8 +19,12 @@ buildPythonPackage rec {
> [...]
> -  propagatedBuildInputs = [
> -    contextlib2
> +  nativeBuildInputs = [
> +    pythonRelaxDepsHook
> +  ];
> +
> +  pythonRemoveDeps = [
> +    "contextlib2"

```suggestion
    # contextlib2 is only needed for backwards compatibility with Python < 3.6,
    # which is not relevant for nixpkgs.
    # Drop after https://github.com/keleshev/schema/pull/273 is released.
    "contextlib2"
```
