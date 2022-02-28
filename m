From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] droidmote: init at 3.0.6
Date: Mon, 28 Feb 2022 19:52:09 +0000
Message-ID: <160246.rc816204019@nixpkgs.nixlore.dev>
In-Reply-To: <160246.patch.ad605efb5fbd@nixpkgs.nixlore.dev>
References: <160246@nixpkgs.nixlore.dev> <160246.patch.ad605efb5fbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160246#discussion_r816204019
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/droidmote/default.nix b/pkgs/tools/inputmethods/droidmote/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  postInstall = ''
> +    patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" $out/bin/droidmote
> +  '';
> +
> +  meta = with lib; {
> +    description = "Control your computer from your couch";
> +    homepage = "https://www.videomap.it/";
> +    license = licenses.unfree;

Have you checked whether this might be `unfreeRedistributable` instead? Perhaps contact upstream.
