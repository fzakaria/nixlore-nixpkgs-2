From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird, thunderbird-bin: fix desktop item
Date: Mon, 31 Oct 2022 12:35:33 +0000
Message-ID: <198608.rc1009363343@nixpkgs.nixlore.dev>
In-Reply-To: <198608.rc1008841830@nixpkgs.nixlore.dev>
References: <198608@nixpkgs.nixlore.dev> <198608.rc1008841830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198608#discussion_r1009363343
X-GitHub-Login: taku0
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

Adding `Office` to `Categories` results in the following message:

```
/nix/store/q5q7kzw09sczj0kjjzcvc7lp3xs9dsnz-thunderbird.desktop/share/applications/thunderbird.desktop: hint: value "Network;Calendar;Chat;ContactManagement;Email;Feed;GTK;News;Office" for key "Categories" in group "Desktop Entry" contains more than one main category; application might appear more than once in the application menu
```

We have three options:

- A. Let Thunderbird appears under both `Network` and `Office`.
- B. Remove `Calendar` and `ContactManagement` from the category.
- C. Keep `Calendar` and `ContactManagement` without `Office`.
