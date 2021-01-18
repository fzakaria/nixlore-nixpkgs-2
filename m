From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imhex: init at 1.6.0-git
Date: Mon, 18 Jan 2021 19:14:35 +0000
Message-ID: <106576.rc559756852@nixpkgs.nixlore.dev>
In-Reply-To: <106576.patch.624acc829daf@nixpkgs.nixlore.dev>
References: <106576@nixpkgs.nixlore.dev> <106576.patch.624acc829daf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106576#discussion_r559756852
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/imhex/default.nix b/pkgs/applications/editors/imhex/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +      sha256 = "1dh77jc8dzc7xvzrabjrspn6lf3w8ab4lddvgpwaq6hd7lkdfpf6";
> +    };
> +  in ''
> +  substituteInPlace source/views/view_pattern.cpp --replace 'patterns' "${patterns}/patterns"
> +  substituteInPlace source/lang/preprocessor.cpp --replace 'include/' "${patterns}/includes/"
> +  '';
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
