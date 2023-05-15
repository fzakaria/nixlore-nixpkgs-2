From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] koreader: add support for aarch64-linux
Date: Mon, 15 May 2023 02:35:15 +0000
Message-ID: <231925.rc1193275331@nixpkgs.nixlore.dev>
In-Reply-To: <231925.rc1193269894@nixpkgs.nixlore.dev>
References: <231925@nixpkgs.nixlore.dev> <231925.rc1193269894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231925#discussion_r1193275331
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/koreader/default.nix b/pkgs/applications/misc/koreader/default.nix
> @@ -63,7 +66,7 @@ stdenv.mkDerivation rec {
>      description =
>        "An ebook reader application supporting PDF, DjVu, EPUB, FB2 and many more formats, running on Cervantes, Kindle, Kobo, PocketBook and Android devices";
>      sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> -    platforms = intersectLists platforms.x86_64 platforms.linux;
> +    platforms = with platforms; intersectLists linux (x86_64 ++ aarch64);

not sure why it was originally using `intersectLists`, writing them out literally just made more sense to me
