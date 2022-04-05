From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] davinci-resolve.beta: init at 17.4.6
Date: Tue, 05 Apr 2022 10:33:46 +0000
Message-ID: <167113.rc842628940@nixpkgs.nixlore.dev>
In-Reply-To: <167113.patch.612aa9dc284a@nixpkgs.nixlore.dev>
References: <167113@nixpkgs.nixlore.dev> <167113.patch.612aa9dc284a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167113#discussion_r842628940
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/davinci-resolve/default.nix b/pkgs/applications/video/davinci-resolve/default.nix
> @@ -1,179 +1,39 @@
> [...]
> +  generic = args:
> +    let
> +      imported = import ./generic.nix args;
> +    in
> +    callPackage imported { };
> +  studio = args:
> +    let
> +      imported = import ./studio.nix args;

is the derivation so different that it can't be in the same file?

you could use an argument `studio ? false` and only if true add certain dependencies or extra stuff

like here: 

https://github.com/NixOS/nixpkgs/blob/fd1ae92290a75941f5095c953c626249149efff6/pkgs/applications/video/vlc/default.nix#L69
