From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird, thunderbird-bin: fix desktop item
Date: Sun, 30 Oct 2022 12:00:42 +0000
Message-ID: <198608.rc1008841830@nixpkgs.nixlore.dev>
In-Reply-To: <198608.patch.aaa9a95e0215@nixpkgs.nixlore.dev>
References: <198608@nixpkgs.nixlore.dev> <198608.patch.aaa9a95e0215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198608#discussion_r1008841830
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -166,38 +166,70 @@ let
> [...]
> -      };
> +        terminal = false;
> +      } // (if libName == "thunderbird"
> +            then {
> +              genericName = "Email Client";
> +              comment = "Read and write e-mails or RSS feeds, or manage tasks on calendars.";
> +              categories = [
> +                "Network" "Calendar" "Chat" "ContactManagement" "Email" "Feed"

The following are printed when building the package:

```
/nix/store/0v4d62kwq4fqrhrwf470xl6vcwkgy0ry-thunderbird.desktop/share/applications/thunderbird.desktop: hint: value item "Calendar" in key "Categories" in group "Desktop Entry" can be extended with another category among the following categories: Office
/nix/store/0v4d62kwq4fqrhrwf470xl6vcwkgy0ry-thunderbird.desktop/share/applications/thunderbird.desktop: hint: value item "ContactManagement" in key "Categories" in group "Desktop Entry" can be extended with another category among the following categories: Office
```
