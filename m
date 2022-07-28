From: "magnouvean" <magnouvean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] somebar: init at 1.0.0
Date: Thu, 28 Jul 2022 16:24:27 +0000
Message-ID: <183164.rc932446834@nixpkgs.nixlore.dev>
In-Reply-To: <183164.rc932282562@nixpkgs.nixlore.dev>
References: <183164@nixpkgs.nixlore.dev> <183164.rc932282562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183164#discussion_r932446834
X-GitHub-Login: magnouvean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/somebar/default.nix b/pkgs/applications/misc/somebar/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  prePatch = "cp ${configFile} src/config.hpp";
> +
> +  meta = with lib; {
> +    homepage = "https://git.sr.ht/~raphi/somebar";
> +    description = "dwm-like bar for dwl";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ magnouvean ];
> +    platforms = platforms.all;

> I don't think that's needed if you're not restricting the platforms.

I guess you are referring to the platforms variable? I saw it done this way in another package so I thought this might have been standard, but you're probably correct. Thinking about it it doesn't really even make sense to package it for all platforms since `dwl` is only used on linux. Maybe I could set the `platforms` to `platforms.linux`?
