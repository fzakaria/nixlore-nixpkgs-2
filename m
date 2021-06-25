From: "mucaho" <mucaho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] protege-distribution: refactor patching process and icon generation
Date: Fri, 25 Jun 2021 18:51:43 +0000
Message-ID: <128027.rc658972361@nixpkgs.nixlore.dev>
In-Reply-To: <128027.rc658742344@nixpkgs.nixlore.dev>
References: <128027@nixpkgs.nixlore.dev> <128027.rc658742344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128027#discussion_r658972361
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

I think you need to logout of your graphical session and log back in again, that updates the menu entries for me at least.

I installed the new version of protege and it was placed into the appropriate sub-menu.

However, I can not verify the window grouping will work correctly, as I don't have window grouping in xfce and I still get `> WM_CLASS(STRING) = "sun-awt-X11-XFramePeer", "java-lang-Thread"` despite the `StartupWMClass` change.

According to [this SO answer](https://askubuntu.com/a/367851): _"So the field called StartupWMClass is a string that defines in which class the application is grouped in the Unity Launcher at startup."_
However, as seen [in this SO post](https://askubuntu.com/a/741940): _"StartupWMClass does not change the actual application window class, but only tells the desktop manager what window class should use to identify the application window(s)."_
On the other hand [this SO user claims](https://askubuntu.com/questions/653702/startupwmclass-will-not-change-wm-class-of-eclipse-ide#comment939567_653702): _"Same behavior here with my both eclipse installations (Java, C++). xprop WM_CLASS gives WM_CLASS(STRING) = "Eclipse", "Eclipse" in both cases [when using different StartupWMClasses]. But my running instances are not grouped."_

Alas, I'm quite puzzled now.
