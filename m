From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factplusplus: init at 1.6.5
Date: Thu, 26 Sep 2024 14:25:39 +0000
Message-ID: <194714.rc1777183450@nixpkgs.nixlore.dev>
In-Reply-To: <194714.rc1776779118@nixpkgs.nixlore.dev>
References: <194714@nixpkgs.nixlore.dev> <194714.rc1776779118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194714#discussion_r1777183450
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/factplusplus/package.nix b/pkgs/by-name/fa/factplusplus/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  '';
> +
> +   meta = with lib; {
> +    description = "Tableaux-based reasoner for expressive Description Logics (DL)";
> +    homepage    = "http://owl.cs.manchester.ac.uk/tools/fact/";
> +    maintainers = [ maintainers.mgttlinger ];
> +    license     = licenses.gpl2Plus;
> +    platforms   = platforms.linux;

It's okay that you're not able to test the other platforms. But AFAIK, `meta.platforms` represents which platforms the (upstream) software supports or what we think it supports if they don't specify anything. Setting `broken = stdenv.hostPlatform.isDarwin` (or alternatively `broken = !stdenv.hostPlatform.isLinux` or `meta.badPlatforms`) would be the way to specify that we currently don't support this platform in nixpkgs (yet).
