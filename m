From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rspamd: fix crashes by disabling pcre2 jit
Date: Mon, 18 Jul 2022 11:30:50 +0000
Message-ID: <181908.rc923257797@nixpkgs.nixlore.dev>
In-Reply-To: <181908.rc923162582@nixpkgs.nixlore.dev>
References: <181908@nixpkgs.nixlore.dev> <181908.rc923162582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181908#discussion_r923257797
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/rspamd/default.nix b/pkgs/servers/mail/rspamd/default.nix
> @@ -9,6 +9,15 @@
> [...]
> +let
> +  # disable jit, which seems to crash rspamd
> +  pcre2' = pcre2.overrideAttrs (old: {
> +    configureFlags = [
> +      "--enable-pcre2-16"
> +      "--enable-pcre2-32"
> +    ];
> +  });

removed the package.
