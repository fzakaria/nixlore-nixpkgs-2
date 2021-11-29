From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Jellyfish: init at 2.3.0
Date: Mon, 29 Nov 2021 20:02:19 +0000
Message-ID: <143066.rc758694330@nixpkgs.nixlore.dev>
In-Reply-To: <143066.patch.6f2af57d862b@nixpkgs.nixlore.dev>
References: <143066@nixpkgs.nixlore.dev> <143066.patch.6f2af57d862b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143066#discussion_r758694330
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/jellyfish/default.nix b/pkgs/applications/science/biology/jellyfish/default.nix
> @@ -1,14 +1,22 @@
> [...]
> +        sha256 = "1d9f0ni2ll1basc5p0shwb4gq1iz1ahnzv2imfgb93bihyvcmq66";
>      };
>  
> +    buildInputs = [ autoconf automake libtool gettext pkg-config ];
> +
> +    preConfigure = ''
> +        autoreconf -i
> +    '';

```suggestion
    nativeBuildInputs = [ autoreconfHook gettext pkg-config ];
```
is gettext used as a binary or cli tool? If it is the first it needs to go to buildInputs.
