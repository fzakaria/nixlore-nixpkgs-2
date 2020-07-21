From: "tgunnoe" <tgunnoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rework androidenv package list generation
Date: Tue, 21 Jul 2020 18:02:41 +0000
Message-ID: <89775.rc458288676@nixpkgs.nixlore.dev>
In-Reply-To: <89775.patch.5b91d4ab6574@nixpkgs.nixlore.dev>
References: <89775@nixpkgs.nixlore.dev> <89775.patch.5b91d4ab6574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89775#discussion_r458288676
X-GitHub-Login: tgunnoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/generated/system-images-google_apis_playstore.nix b/pkgs/development/mobile/androidenv/generated/system-images-google_apis_playstore.nix
> @@ -47,18 +47,116 @@
> [...]
> +    archives.all = fetchurl {
> +      url = https://dl.google.com/android/repository/sys-img/google_apis_playstore/x86_64-29_r08-darwin.zip;
> +      sha1 = "94835980b4a6eaeeb41936d7fb1381698e48433a";
> +      url = https://dl.google.com/android/repository/sys-img/google_apis_playstore/x86_64-29_r08-linux.zip;
> +      sha1 = "94835980b4a6eaeeb41936d7fb1381698e48433a";
> +    };
> +  };
> +  "R".google_apis_playstore."x86" = {

Dup of the above, for the `*-windows.zip` 

The one below has `*-darwin.zip` and `*-linux.zip`

Maybe these were meant to be combined into one set, and `archives.all` should be `archives = { windows= fetchurl{..}; darwin = fetchurl {...}; linux = fetchurl {...}; }`

That's how information is being consistently duplicated in these files.
