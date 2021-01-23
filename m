From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nheko: build with VoIP support
Date: Sat, 23 Jan 2021 16:35:41 +0000
Message-ID: <110595.rc563172094@nixpkgs.nixlore.dev>
In-Reply-To: <110595.rc563155117@nixpkgs.nixlore.dev>
References: <110595@nixpkgs.nixlore.dev> <110595.rc563155117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110595#discussion_r563172094
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/nheko/default.nix b/pkgs/applications/networking/instant-messengers/nheko/default.nix
> @@ -23,8 +23,22 @@
> [...]
>  , nlohmann_json
> +, voipSupport ? true
> +  , gst_all_1
> +  , libnice
>  }:
>  
> +let
> +  voipDeps = with gst_all_1; [

I'd guess the question is more along the lines of, in particular, “is gst-plugins-bad actually necessary?” (VoIP sounds like it should probably be in good) — to which, not having tested, I can't say anything
