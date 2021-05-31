From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clifm: init at 1.1
Date: Mon, 31 May 2021 11:49:19 +0000
Message-ID: <125052.rc642429457@nixpkgs.nixlore.dev>
In-Reply-To: <125052.rc642421639@nixpkgs.nixlore.dev>
References: <125052@nixpkgs.nixlore.dev> <125052.rc642421639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125052#discussion_r642429457
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/clifm/default.nix b/pkgs/applications/misc/clifm/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  postFixup = ''
> +      wrapProgram ${placeholder "out"}/bin/clifm \
> +        --prefix PATH : "${makeBinPath wrapBins}"
> +  '';
> +
> +  enableParallelBuilding = true;
> +
> +  meta = {

IMO, this modification is not necessary. `with lib;` is coded at top of derivation which is needed by other parts.
