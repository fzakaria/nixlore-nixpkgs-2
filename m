From: "mucaho" <mucaho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] protege-distribution: refactor patching process and icon generation
Date: Fri, 25 Jun 2021 19:24:26 +0000
Message-ID: <128027.rc658989158@nixpkgs.nixlore.dev>
In-Reply-To: <128027.rc658742344@nixpkgs.nixlore.dev>
References: <128027@nixpkgs.nixlore.dev> <128027.rc658742344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128027#discussion_r658989158
X-GitHub-Login: mucaho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/protege-distribution/default.nix b/pkgs/development/web/protege-distribution/default.nix
> @@ -56,7 +58,7 @@ stdenv.mkDerivation rec {
>      (makeDesktopItem {
>        name = "Protege";
>        desktopName = "Protege Desktop";
> -      icon = "protege.ico";
> +      icon = "protege";

Actually, I found the option for grouping applications. After conducting multiple tests, it does not work as expected. `StartupWMClass` has no effect on the grouping, at least in xfce, as the WM_Class still says "java-lang-Thread" - that's also the name of the group created.

The only proper solution I have found is to fix this upstream, in protege itself, e.g. see https://stackoverflow.com/a/29218320.

Unless someone else has a better idea, I'd suggest to remove that `StartupWMClass` entry, since it doesn't achieve anything apparently.
Sorry for bothering you with this, it seems I was missing a piece copying the desktop configuration from IntelliJ.
