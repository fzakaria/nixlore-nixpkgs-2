From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mftrace: init at 1.2.20
Date: Sun, 11 Apr 2021 10:34:57 +0000
Message-ID: <118660.rc611166931@nixpkgs.nixlore.dev>
In-Reply-To: <118660.rc611143026@nixpkgs.nixlore.dev>
References: <118660@nixpkgs.nixlore.dev> <118660.rc611143026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118660#discussion_r611166931
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/mftrace/default.nix b/pkgs/tools/typesetting/tex/mftrace/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +  buildInputs = [ fontforge potrace ];
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/mftrace --prefix PATH : ${lib.makeBinPath buildInputs}
> +  '';
> +
> +  passthru.tlType = "bin";

> It should be perfectly functional as a standalone program.

That's the thing, it doesn't work at all without t1utils and metafont. I am happy to drop this change, but, a last defence: I wrote this in order to let `texlive.combine` resolve mftrace's dependencies at installation time, instead of having the user figuring it out. The stronger approach would be to specify a custom combination in the `buildInputs`, but it cannot work due to kpathsea shenanigans. This is the next best thing as far as I can tell.

My underlying request is: the packages (mftrace, LaTeXML, possibly others?) that have a dependency on texlive, but cannot use `buildInputs`/`makeWrapper`, should be made able to pass their dependencies to `texlive.combine`. This orthogonal to providing texmf files, I think.
