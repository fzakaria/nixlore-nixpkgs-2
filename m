From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxen: init at 9.1.3
Date: Fri, 09 Jul 2021 17:36:37 +0000
Message-ID: <129573.rc667111123@nixpkgs.nixlore.dev>
In-Reply-To: <129573.rc665785661@nixpkgs.nixlore.dev>
References: <129573@nixpkgs.nixlore.dev> <129573.rc665785661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129573#discussion_r667111123
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/oxen/default.nix b/pkgs/applications/blockchains/oxen/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +    repo = "oxen-core";
> +    rev = "v${version}";
> +    sha256 = "11g3wqn0syk47yfcsdql5737kpad8skwdxhifn2yaz9zy8n3xqqb";
> +    fetchSubmodules = true;
> +  };
> +
> +  # Required for static linking, the only supported install path
> +  lbzmqsrc = fetchurl {

It has to match exactly the bithash that they will use in their particular receipt for static build. I'd leave it here. They know how they want it.
