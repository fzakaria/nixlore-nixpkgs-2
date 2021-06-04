From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clifm: init at 1.1
Date: Fri, 04 Jun 2021 07:55:10 +0000
Message-ID: <125052.rc645368795@nixpkgs.nixlore.dev>
In-Reply-To: <125052.rc642421639@nixpkgs.nixlore.dev>
References: <125052@nixpkgs.nixlore.dev> <125052.rc642421639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125052#discussion_r645368795
X-GitHub-Login: SuperSandro2000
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

Which is bad practice because with should be used with the smallest scope possible and writing it before optional is encouraged.
