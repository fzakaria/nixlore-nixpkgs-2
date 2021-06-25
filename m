From: "mucaho" <mucaho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] protege-distribution: refactor patching process and icon generation
Date: Fri, 25 Jun 2021 12:56:17 +0000
Message-ID: <128027.rc658742344@nixpkgs.nixlore.dev>
In-Reply-To: <128027.patch.0cd20c12ec2a@nixpkgs.nixlore.dev>
References: <128027@nixpkgs.nixlore.dev> <128027.patch.0cd20c12ec2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128027#discussion_r658742344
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

The `StartupWMClass` is an important entry to set in your desktop file for Java applications.
Otherwise, when I run `$ xprop WM_CLASS` and click on your Protege appplication I get `> WM_CLASS(STRING) = "sun-awt-X11-XFramePeer", "java-lang-Thread"`
The problem is every Java application has that `WM_CLASS` per default, so grouping of multiple application instances doesn't work properly on MacOS, for example.

Furthermore it would be prudent to put Protege in a specific application category, like e.g. `Development`, as otherwise it's put under a catch-all directory in the start menu (for me as an Xfce user, at least).
