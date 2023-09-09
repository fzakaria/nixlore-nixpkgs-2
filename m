From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] notmuch: fix cross
Date: Sat, 09 Sep 2023 14:22:05 +0000
Message-ID: <225111.rc1320576550@nixpkgs.nixlore.dev>
In-Reply-To: <225111.patch.226fb5e40377@nixpkgs.nixlore.dev>
References: <225111@nixpkgs.nixlore.dev> <225111.patch.226fb5e40377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225111#discussion_r1320576550
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/notmuch/default.nix b/pkgs/applications/networking/mailreaders/notmuch/default.nix
> @@ -124,6 +152,8 @@ stdenv.mkDerivation rec {
>    + lib.optionalString withSfsexp ''
>      cp notmuch-git $out/bin/notmuch-git
>      wrapProgram $out/bin/notmuch-git --prefix PATH : $out/bin:${lib.getBin git}/bin
> +  '' + ''
> +    mkdir -p $info

Why is this needed all of a sudden?
