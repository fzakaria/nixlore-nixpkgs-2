From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dirdiff: init at 2.1
Date: Thu, 25 Feb 2021 03:30:54 +0000
Message-ID: <113177.rc582496544@nixpkgs.nixlore.dev>
In-Reply-To: <113177.rc576015741@nixpkgs.nixlore.dev>
References: <113177@nixpkgs.nixlore.dev> <113177.rc576015741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113177#discussion_r582496544
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/dirdiff/default.nix b/pkgs/tools/text/dirdiff/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    url = "https://www.samba.org/ftp/paulus/dirdiff-2.1.tar.gz";
> +    sha256 = "0lljd8av68j70733yshzzhxjr1lm0vgmbqsm8f02g03qsma3cdyb";
> +  };
> +
> +  buildInputs = [ tcl tk ];
> +
> +  # Some light path patching.
> +  inherit tcl tk;

These environment variables are used by `substituteInPlace --subst-var`.  I could use `--subst-var-by` instead to avoid the environment variables...
