From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onlyoffice-bin: init at 6.1.0
Date: Sun, 14 Mar 2021 23:24:56 +0000
Message-ID: <116343.rc593978890@nixpkgs.nixlore.dev>
In-Reply-To: <116343.rc593961809@nixpkgs.nixlore.dev>
References: <116343@nixpkgs.nixlore.dev> <116343.rc593961809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116343#discussion_r593978890
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/onlyoffice-bin/default.nix b/pkgs/applications/office/onlyoffice-bin/default.nix
> @@ -0,0 +1,163 @@
> [...]
> +  #
> +  # into `~/.local/share/fonts/`, otherwise the default template fonts, and
> +  # things like bullet points, will not look as expected.
> +
> +  # TODO: Find out which of these fonts we'd be allowed to distribute along
> +  #       with this package, or how to make this easier for users otherwise.
> +
> +  noto-fonts-cjk = fetchurl {

That seems to be something slightly different, and 10x much larger:

Nixpkgs' `noto-fonts-cjk`:

```
115M	/nix/store/rylkxlfxqp95z0hxyx6mqzfxvnfpw3ld-noto-fonts-cjk-2.001/share/fonts/opentype/noto-cjk/NotoSansCJK.ttc
```

This one used:

```
16M	/nix/store/zwpnc457ln4nf4brri9m2pcqa678cp48-onlyoffice-desktopeditors-6.1.0/share/desktopeditors/fonts/n1nd1bgihg5gwv2if7kcfqkbrlg8zwv4-NotoSansCJKsc-Regular.otf
```

I suppose `.ttc` is some kind of collection of multiple fonts?
