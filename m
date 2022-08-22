From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tessen: init at unstable-2022-08-04
Date: Mon, 22 Aug 2022 17:04:16 +0000
Message-ID: <187900.rc951681490@nixpkgs.nixlore.dev>
In-Reply-To: <187900.patch.ffd99e79b3c0@nixpkgs.nixlore.dev>
References: <187900@nixpkgs.nixlore.dev> <187900.patch.ffd99e79b3c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187900#discussion_r951681490
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/tessen/default.nix b/pkgs/tools/security/tessen/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  src = fetchFromSourcehut {
> +    owner = "~ayushnix";
> +    repo  = pname;
> +    rev = "8758a09345f6eef24764de4a0efad737f12562c8";
> +    sha256  = "sha256-U6obXpYzIprOJ+b3QiE+eDOq1s0DYiwM55qTga9/8TE=";
> +  };
> +
> +  buildInputs = [ passBackend picker wtype wl-clipboard ];

I assume these packages have to be available at runtime. In that case maybe it makes sense to move them to `propagatedUserEnvPkgs`?
