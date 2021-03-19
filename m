From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] discourse: Add package and NixOS module
Date: Fri, 19 Mar 2021 08:15:15 +0000
Message-ID: <116074.rc597480030@nixpkgs.nixlore.dev>
In-Reply-To: <116074.rc597301047@nixpkgs.nixlore.dev>
References: <116074@nixpkgs.nixlore.dev> <116074.rc597301047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116074#discussion_r597480030
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/discourse/mail_receiver/default.nix b/pkgs/servers/web-apps/discourse/mail_receiver/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +    cp -r receive-mail discourse-smtp-fast-rejection $out/bin/
> +    cp -r lib $out/
> +
> +    wrapProgram $out/bin/receive-mail --set RUBYLIB $out/lib
> +    wrapProgram $out/bin/discourse-smtp-fast-rejection --set RUBYLIB $out/lib
> +  '';
> +}

Oops! I've added it, but upstream doesn't list a license. I've created https://github.com/discourse/mail-receiver/pull/8 to remedy this, but for now I've left out the license attribute.
