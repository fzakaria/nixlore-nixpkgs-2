From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netflix: init
Date: Thu, 01 Dec 2022 14:38:08 +0000
Message-ID: <156169.rc1037187414@nixpkgs.nixlore.dev>
In-Reply-To: <156169@nixpkgs.nixlore.dev>
References: <156169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156169#discussion_r1037187414
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/netflix-shortcut/default.nix b/pkgs/applications/video/netflix-shortcut/default.nix
> @@ -0,0 +1,30 @@
> +{ fetchurl, google-chrome, lib, makeDesktopItem }:
> +
> +(makeDesktopItem {
> +  name = "Netflix via Google Chrome";
> +  exec = "${google-chrome}/bin/${google-chrome.meta.mainProgram} --app=https://netflix.com";

Nit: this exec= line will bitrot if the desktop file is placed in ~/.config/autostart. An idea could be to write a one-liner script named e.g. `netflix-in-google-chrome`, which could be referenced by name in the desktop file.
