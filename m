From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] abuild: init at 3.7.0
Date: Mon, 30 Aug 2021 13:19:42 +0000
Message-ID: <136089.rc698481066@nixpkgs.nixlore.dev>
In-Reply-To: <136089.patch.fdad7052146e@nixpkgs.nixlore.dev>
References: <136089@nixpkgs.nixlore.dev> <136089.patch.fdad7052146e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136089#discussion_r698481066
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/abuild/default.nix b/pkgs/development/tools/abuild/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +      --replace '-Werror' '-Wno-error' \
> +      --replace 'chmod' 'echo'
> +  '';
> +
> +  installFlags = [
> +    "DESTDIR=$(out)"
> +    "prefix="
> +  ];

`DESTDIR` should not be used, see https://github.com/NixOS/nixpkgs/issues/65718.

```suggestion
  makeFlags = [
    "prefix=${placeholder "out"}"
  ];

  installFlags = [
    "sysconfdir=${placeholder "out"}/etc"
  ];
```
