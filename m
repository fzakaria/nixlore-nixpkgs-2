From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nheko: build with VoIP support
Date: Sat, 23 Jan 2021 17:18:13 +0000
Message-ID: <110595.rc563176442@nixpkgs.nixlore.dev>
In-Reply-To: <110595.rc563155117@nixpkgs.nixlore.dev>
References: <110595@nixpkgs.nixlore.dev> <110595.rc563155117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110595#discussion_r563176442
X-GitHub-Login: pstn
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

It is specified as a dependency upstream and [referenced in the code](https://github.com/Nheko-Reborn/nheko/blob/9192dc8ae5b9d1a38a108633e9e33fddb4d5187e/src/WebRTCSession.cpp#L437). I think it's needed for supported video codecs.
