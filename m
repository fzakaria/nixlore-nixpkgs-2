From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signald: reduce closure size by switching to a custom JRE bundle
Date: Sun, 19 Dec 2021 14:41:21 +0000
Message-ID: <150493.rc771959096@nixpkgs.nixlore.dev>
In-Reply-To: <150493.rc767353530@nixpkgs.nixlore.dev>
References: <150493@nixpkgs.nixlore.dev> <150493.rc767353530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150493#discussion_r771959096
X-GitHub-Login: Ma27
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

I did it on my own by dogfooding this. However, you're right, maintaining this on our own is somewhat dangerous, especially since we'll need someone to thoroughly test it on each package change.

I guess I'll file a PR against upstream to make sure that we can just use whatever they're using.
