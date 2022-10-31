From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird, thunderbird-bin: fix desktop item
Date: Mon, 31 Oct 2022 12:40:22 +0000
Message-ID: <198608.rc1009368230@nixpkgs.nixlore.dev>
In-Reply-To: <198608.rc1008841830@nixpkgs.nixlore.dev>
References: <198608@nixpkgs.nixlore.dev> <198608.rc1008841830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198608#discussion_r1009368230
X-GitHub-Login: vcunat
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

A. would be weird, I think.
