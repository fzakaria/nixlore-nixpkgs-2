From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python3-application: init at 3.0.3
Date: Mon, 20 Sep 2021 18:03:54 +0000
Message-ID: <138587.rc712396623@nixpkgs.nixlore.dev>
In-Reply-To: <138587.patch.7489dfad8b40@nixpkgs.nixlore.dev>
References: <138587@nixpkgs.nixlore.dev> <138587.patch.7489dfad8b40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138587#discussion_r712396623
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python3-application/default.nix b/pkgs/development/python-modules/python3-application/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    sha256 = "sha256-oscUI/Ag/UXmAi/LN1pPTdyqQe9aAfeQzhKFxaTmW3A=";
> +  };
> +
> +  patches = [
> +    # Apply bugfix commit that is not yet part of a release
> +    (fetchpatch {
> +      name = "fix-time-import.patch";
> +      url = "https://github.com/${owner}/${pname}/commit/695f7d769e69c84e065872ffb403157d0af282fd.patch";

eventually the patch will be gone, and then we will only need owner once. So i would just inline it for now

```suggestion
  src = fetchFromGitHub {
    owner = "AGProjects";
    repo = pname;
    rev = version;
    sha256 = "sha256-oscUI/Ag/UXmAi/LN1pPTdyqQe9aAfeQzhKFxaTmW3A=";
  };

  patches = [
    # Apply bugfix commit that is not yet part of a release
    (fetchpatch {
      name = "fix-time-import.patch";
      url = "https://github.com/AGProjects/${pname}/commit/695f7d769e69c84e065872ffb403157d0af282fd.patch";
```
