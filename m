From: "strangeglyph" <strangeglyph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add 'cookbook', a simple recipe hoster
Date: Sun, 08 Jan 2023 20:50:02 +0000
Message-ID: <209725.rc1064200413@nixpkgs.nixlore.dev>
In-Reply-To: <209725.rc1064184677@nixpkgs.nixlore.dev>
References: <209725@nixpkgs.nixlore.dev> <209725.rc1064184677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209725#discussion_r1064200413
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1979,6 +1979,8 @@ self: super: with self; {
>  
>    convertdate = callPackage ../development/python-modules/convertdate { };
>  
> +  cookbook = callPackage ../servers/cookbook { };

You could probably feasibly run it from the command line (in fact, that's the debug mode), but the more common way to run it is via some wsgi server (like uwsgi, see module), which then imports cookbook as a library.
