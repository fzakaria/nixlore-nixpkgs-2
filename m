From: "tgunnoe" <tgunnoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rework androidenv package list generation
Date: Tue, 21 Jul 2020 17:54:29 +0000
Message-ID: <89775.rc458283536@nixpkgs.nixlore.dev>
In-Reply-To: <89775.patch.5b91d4ab6574@nixpkgs.nixlore.dev>
References: <89775@nixpkgs.nixlore.dev> <89775.patch.5b91d4ab6574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89775#discussion_r458283536
X-GitHub-Login: tgunnoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/generated/system-images-android.nix b/pkgs/development/mobile/androidenv/generated/system-images-android.nix
> @@ -277,17 +277,39 @@
> [...]
> +  };
> +  "29".default."x86" = {
> +    name = "system-image-29-default-x86";
> +    path = "system-images/android-29/default/x86";
> +    revision = "29-default-x86";
> +    displayName = "Intel x86 Atom System Image";
> +    archives.all = fetchurl {
> +      url = https://dl.google.com/android/repository/sys-img/android/x86-29_r07-darwin.zip;

There are many of these duplicates of `url` and `sha1` in the archives
