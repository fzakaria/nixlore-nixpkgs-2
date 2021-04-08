From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mftrace: init at 1.2.20
Date: Thu, 08 Apr 2021 21:58:54 +0000
Message-ID: <118660.rc610143243@nixpkgs.nixlore.dev>
In-Reply-To: <118660.rc610085603@nixpkgs.nixlore.dev>
References: <118660@nixpkgs.nixlore.dev> <118660.rc610085603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118660#discussion_r610143243
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/mftrace/default.nix b/pkgs/tools/typesetting/tex/mftrace/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/mftrace --prefix PATH : ${lib.makeBinPath buildInputs}
> +  '';
> +
> +  passthru.tlType = "bin";
> +  passthru.pkgs = [ self ] ++ (builtins.concatMap (builtins.getAttr "pkgs")
> +    (with texlive; [ kpathsea t1utils metafont ]));

It is supposed to pull all the transitive dependencies of those three packages (based on how it's done in `flatDeps` inside `texlive/default.nix`). The only other packages with `tlType`/`pkgs` are `auctex` and `noweb`, and they do not specify dependencies, so it is indeed a new thing. @veprbl would you be able to confirm that I got this right?
