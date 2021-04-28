From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fishplugins: forgit fix dependency linking
Date: Wed, 28 Apr 2021 14:40:39 +0000
Message-ID: <120962.rc622248244@nixpkgs.nixlore.dev>
In-Reply-To: <120962.patch.0e8345a0932d@nixpkgs.nixlore.dev>
References: <120962@nixpkgs.nixlore.dev> <120962.patch.0e8345a0932d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120962#discussion_r622248244
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/forgit.nix b/pkgs/shells/fish/plugins/forgit.nix
> @@ -4,7 +4,13 @@ buildFishPlugin rec {
> [...]
> -  buildInputs = [ git fzf ];
> +  preFixup = ''
> +    substituteInPlace $out/share/fish/vendor_conf.d/forgit.plugin.fish \
> +      --replace "fzf " "${fzf}/bin/fzf "
> +
> +    substituteInPlace $out/share/fish/vendor_conf.d/forgit.plugin.fish \
> +      --replace "git " "${git}/bin/git "
> +  '';

You can combine both:

```suggestion
  preFixup = ''
    substituteInPlace "$out/share/fish/vendor_conf.d/forgit.plugin.fish" \
      --replace "fzf " "${fzf}/bin/fzf " \
      --replace "git " "${git}/bin/git "
  '';
```
