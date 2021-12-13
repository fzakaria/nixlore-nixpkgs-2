From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signald: reduce closure size by switching to a custom JRE bundle
Date: Mon, 13 Dec 2021 00:33:22 +0000
Message-ID: <150493.rc767353530@nixpkgs.nixlore.dev>
In-Reply-To: <150493.patch.7863012e6ccf@nixpkgs.nixlore.dev>
References: <150493@nixpkgs.nixlore.dev> <150493.patch.7863012e6ccf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150493#discussion_r767353530
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signald/default.nix b/pkgs/applications/networking/instant-messengers/signald/default.nix
> @@ -18,6 +18,23 @@ let
>      sha256 = "sha256-504je6hKciUGelVCGZjxGjHi1qZQaovagXD5PBQP+mM=";
>    };
>  
> +  jre' = jre_minimal.override {
> +    jdk = jdk17_headless;
> +    modules = [
> +      "java.base"

How did you get the list of these modules? Couldn't it break at runtime if you miss one? Also in the case it's based on some source you should probably add a comment how you got them.
