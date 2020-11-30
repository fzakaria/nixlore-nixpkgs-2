From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-engines.rime: init at 1.4.0
Date: Mon, 30 Nov 2020 15:39:19 +0000
Message-ID: <105449.rc532690257@nixpkgs.nixlore.dev>
In-Reply-To: <105449.patch.1b94c6d0acd4@nixpkgs.nixlore.dev>
References: <105449@nixpkgs.nixlore.dev> <105449.patch.1b94c6d0acd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105449#discussion_r532690257
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-rime/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-rime/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  postInstall = ''
> +    substituteInPlace \
> +      $out/share/ibus/component/rime.xml \
> +      --replace '/usr/lib/ibus-rime' \
> +                "$out/libexec" \
> +      --replace '/usr/share' \
> +                "$out/share"

```suggestion
    substituteInPlace $out/share/ibus/component/rime.xml \
      --replace '/usr/lib/ibus-rime' "$out/libexec" \
      --replace '/usr/share' "$out/share"
```
