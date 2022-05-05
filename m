From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teleport: 8.1.3 -> 9.1.2, add rdpclient
Date: Thu, 05 May 2022 22:09:34 +0000
Message-ID: <171165.rc866350503@nixpkgs.nixlore.dev>
In-Reply-To: <171165.rc862763655@nixpkgs.nixlore.dev>
References: <171165@nixpkgs.nixlore.dev> <171165.rc862763655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171165#discussion_r866350503
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/teleport/default.nix b/pkgs/servers/teleport/default.nix
> @@ -61,22 +86,29 @@ buildGoModule rec {
> [...]
> +      cp -r ${webassets}/* webassets/
> +      make lib/web/build/webassets
> +
> +      cp -r ${rustDeps}/. .
> +    '';
>  
> -  doCheck = !stdenv.isDarwin;
> +  doCheck = false;

I am not necessarily against it, although we'd have to see about long-term maintenance. Would like to get a second opinion on the best approach here.

Does this also fix tests on darwin (i.e. we can remove `!stdenv.isDarwin`)?
