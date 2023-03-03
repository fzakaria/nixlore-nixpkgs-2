From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.radian: init at 0.6.4 and provide radianWrapper
Date: Fri, 03 Mar 2023 21:39:04 +0000
Message-ID: <217517.rc1125037332@nixpkgs.nixlore.dev>
In-Reply-To: <217517.patch.e730867dc051@nixpkgs.nixlore.dev>
References: <217517@nixpkgs.nixlore.dev> <217517.patch.e730867dc051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217517#discussion_r1125037332
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/wrapper-radian.nix b/pkgs/development/r-modules/wrapper-radian.nix
> @@ -0,0 +1,37 @@
> [...]
> +}:
> +
> +runCommand (radian.name + "-wrapper") {
> +  preferLocalBuild = true;
> +  allowSubstitutes = false;
> +
> +  buildInputs = [ radian ] ++ recommendedPackages ++ packages
> +    ++ (if wrapR then [ R ] else [ ]);

```suggestion
    ++ lib.optional wrapR R;
```
