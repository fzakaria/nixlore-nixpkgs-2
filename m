From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rubyfmt: init at 0.8.1
Date: Sat, 06 May 2023 20:17:35 +0000
Message-ID: <215651.rc1186741814@nixpkgs.nixlore.dev>
In-Reply-To: <215651.patch.42fddd0710fa@nixpkgs.nixlore.dev>
References: <215651@nixpkgs.nixlore.dev> <215651.patch.42fddd0710fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215651#discussion_r1186741814
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rubyfmt/default.nix b/pkgs/development/tools/rubyfmt/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +    libobjc
> +    libunwind
> +    Foundation
> +    Security
> +  ];
> +
> +  preConfigure = ''
> +    (cd librubyfmt/ruby_checkout && autoreconf --install --force --verbose && ./configure)

```suggestion
    pushd librubyfmt/ruby_checkout 
    autoreconf --install --force --verbose 
    ./configure
    popd
```
