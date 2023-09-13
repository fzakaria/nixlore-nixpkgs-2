From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] globaleaks: init at 4.13.0
Date: Wed, 13 Sep 2023 11:00:08 +0000
Message-ID: <252335.rc1324342955@nixpkgs.nixlore.dev>
In-Reply-To: <252335.patch.5e32c0b63be9@nixpkgs.nixlore.dev>
References: <252335@nixpkgs.nixlore.dev> <252335.patch.5e32c0b63be9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252335#discussion_r1324342955
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/globaleaks/default.nix b/pkgs/servers/web-apps/globaleaks/default.nix
> @@ -0,0 +1,118 @@
> [...]
> +      txtorcon
> +      clientPackage
> +    ];
> +
> +    # Done so globaleaks can recognize where the client is built
> +    postPatch = ''
> +      substituteInPlace globaleaks/settings.py \
> +      --replace '/usr/share/globaleaks/client/' '${clientPackage}/lib/node_modules/GlobaLeaks/build'

```suggestion
        --replace '/usr/share/globaleaks/client/' '${clientPackage}/lib/node_modules/GlobaLeaks/build'
```
