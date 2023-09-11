From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastcdr: init at 1.1.1
Date: Mon, 11 Sep 2023 22:47:33 +0000
Message-ID: <254630.rc1322147839@nixpkgs.nixlore.dev>
In-Reply-To: <254630.patch.7844807c9a68@nixpkgs.nixlore.dev>
References: <254630@nixpkgs.nixlore.dev> <254630.patch.7844807c9a68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254630#discussion_r1322147839
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fastcdr/default.nix b/pkgs/development/libraries/fastcdr/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  doCheck = true;
> +
> +  checkInputs = [ gtest ];
> +
> +  postInstall = lib.optionalString withDocs ''
> +    mkdir -p $doc/share/doc/
> +    mv $out/share/doc $doc/share/doc/${finalAttrs.pname}

If docs will be built and installed anyway (you are merely moving directories here), then this code is not useful.
