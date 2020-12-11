From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rework androidenv package list generation
Date: Fri, 11 Dec 2020 04:23:15 +0000
Message-ID: <89775.rc540680670@nixpkgs.nixlore.dev>
In-Reply-To: <89775.rc537323682@nixpkgs.nixlore.dev>
References: <89775@nixpkgs.nixlore.dev> <89775.rc537323682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89775#discussion_r540680670
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/examples/shell.nix b/pkgs/development/mobile/androidenv/examples/shell.nix
> @@ -0,0 +1,107 @@
> [...]
> +      tools = "26.1.1";
> +      platformTools = "30.0.5";
> +      buildTools = "30.0.2";
> +      ndk = "21.3.6528147";
> +      cmake = "3.10.2";
> +    };
> +
> +    platforms = ["23" "24" "25" "26" "27" "28" "29"];

I tried it (had to change buildTools back to 29.0.2) and it seemed to work up until this point:

```
   > Android resource linking failed
     AAPT: unknown option '--no-proguard-location-reference'.
```

 I've added API 30 to the example shell.nix too FWIW.
