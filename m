From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkscape/silhouette: init at 1.28
Date: Fri, 30 Jun 2023 08:35:56 +0000
Message-ID: <239349.rc1247597829@nixpkgs.nixlore.dev>
In-Reply-To: <239349.rc1239717231@nixpkgs.nixlore.dev>
References: <239349@nixpkgs.nixlore.dev> <239349.rc1239717231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239349#discussion_r1247597829
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/extensions/silhouette/default.nix b/pkgs/applications/graphics/inkscape/extensions/silhouette/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +  postFixup = ''
> +    wrapPythonProgramsIn "$out/share/inkscape/extensions/" "$out $pythonPath"
> +  '';
> +
> +  meta = with lib; {
> +    description = "An extension to drive Silhouette vinyl cutters (e.g. Cameo, Portrait, Curio series) from within inkscape.";
> +    homepage = "https://github.com/fablabnbg/inkscape-silhouette";
> +    license = licenses.gpl2;

Ahh, I see. Then I really have no idea what the license is for this software. It doesn't seem to follow the GPL advice to include a notice on each file. Per the instructions [here](https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206), I've reached out to the maintainer [here](https://github.com/fablabnbg/inkscape-silhouette/issues/239) to seek clarity.

What does this mean for this PR? Do we have to wait until we have a clear answer on this, or can we use the ambiguous `gpl2` until we get an answer on that github issue I posted?
