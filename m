From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mftrace: init at 1.2.20
Date: Sun, 11 Apr 2021 11:30:43 +0000
Message-ID: <118660.rc611174031@nixpkgs.nixlore.dev>
In-Reply-To: <118660.rc610085603@nixpkgs.nixlore.dev>
References: <118660@nixpkgs.nixlore.dev> <118660.rc610085603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118660#discussion_r611174031
X-GitHub-Login: veprbl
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

Yes, this is how texlive "packages" work. I would write `kpathsea.pkgs ++ t1utils.pkgs ++ metafont.pkgs`, but it's just my preference.
