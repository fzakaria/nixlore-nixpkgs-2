From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] discord: add option to install Vencord
Date: Thu, 04 May 2023 12:14:12 +0000
Message-ID: <229173.rc1184931173@nixpkgs.nixlore.dev>
In-Reply-To: <229173.r1412958875@nixpkgs.nixlore.dev>
References: <229173@nixpkgs.nixlore.dev> <229173.r1412958875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229173#discussion_r1184931173
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/vencord/default.nix b/pkgs/development/misc/vencord/default.nix
> @@ -48,13 +49,13 @@ buildNpmPackage rec {
>    ];
>  
>    installPhase = ''
> -    cp -r dist/extension-unpacked $out

maybe change it to:
`cp -r dist/ $out` for build
`cp -r dist/extension-unpacked $out` for buildWeb

This way only the necessary files for vencord web extension will be installed and there will be no need for the `/extension-unpacked` part in
`vencord = "${vencord-web-extension}/extension-unpacked";` (`webcord-vencord/default.nix`)
