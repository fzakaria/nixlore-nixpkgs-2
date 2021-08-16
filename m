From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soupault: init at 3.1.0
Date: Mon, 16 Aug 2021 14:56:03 +0000
Message-ID: <134306.rc689611192@nixpkgs.nixlore.dev>
In-Reply-To: <134306.rc689530424@nixpkgs.nixlore.dev>
References: <134306@nixpkgs.nixlore.dev> <134306.rc689530424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134306#discussion_r689611192
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/soupault/default.nix b/pkgs/tools/typesetting/soupault/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  useDune2 = true;
> +
> +  src = fetchgit {
> +    url = "https://github.com/dmbaturin/soupault.git";
> +    rev = "${version}";
> +    sha256 = "sha256-SVNC2DbdciunSKTCmmX0SqaEXMe1DkVX4VJTqriI8Y4=";
> +  };

Why though? There's a precedence for this project changing this to a different Git repo in the future if more people support the Git independence. The original commit for `3.0.0` used Codeberg. Why should GitHub get special treatment? `fetchgit` is Git-forge-agnostic and would create a 1-line diff if that changed instead of a 4-line diff in the future.
