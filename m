From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.yoda: 1.9.6 -> 1.9.7
Date: Fri, 23 Dec 2022 22:30:16 +0000
Message-ID: <207439.rc1056676820@nixpkgs.nixlore.dev>
In-Reply-To: <207439.patch.966451750621@nixpkgs.nixlore.dev>
References: <207439@nixpkgs.nixlore.dev> <207439.patch.966451750621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207439#discussion_r1056676820
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/physics/yoda/default.nix b/pkgs/development/libraries/physics/yoda/default.nix
> @@ -1,19 +1,40 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    python
> +  ] ++ (with python.pkgs; [
> +    numpy
> +    matplotlib
> +  ]) ++ lib.optional withRootSupport [

```suggestion
  ]) ++ lib.optionals withRootSupport [
```
