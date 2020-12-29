From: "bouk" <bouk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fishPlugins: create scope and add some plugins
Date: Tue, 29 Dec 2020 08:30:41 +0000
Message-ID: <107834.rc549615685@nixpkgs.nixlore.dev>
In-Reply-To: <107834.rc549605081@nixpkgs.nixlore.dev>
References: <107834@nixpkgs.nixlore.dev> <107834.rc549605081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107834#discussion_r549615685
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8744,6 +8744,8 @@ in
>  
>    fish = callPackage ../shells/fish { };
>  
> +  fishPlugins = recurseIntoAttrs (callPackage ../misc/fish-plugins { });
> +
>    fish-foreign-env = callPackage ../shells/fish/fish-foreign-env { };

Kind of tangental, I created https://github.com/bouk/babelfish to avoid having fish-foreign-env in my shell, because it's super slow in my experience. Spawning a prompt takes more than a second. Might be worth integrating in the future.

And I agree we should move ffe into the fishPlugins scope
