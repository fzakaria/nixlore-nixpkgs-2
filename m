From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mlterm: Add support for many build configuration variables
Date: Mon, 17 Apr 2023 12:21:22 +0000
Message-ID: <226218.rc1168600616@nixpkgs.nixlore.dev>
In-Reply-To: <226218.patch.66d6ebe593b7@nixpkgs.nixlore.dev>
References: <226218@nixpkgs.nixlore.dev> <226218.patch.66d6ebe593b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226218#discussion_r1168600616
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/mlterm/default.nix b/pkgs/applications/terminal-emulators/mlterm/default.nix
> @@ -1,11 +1,71 @@
> [...]
> +, SDL2 # for the "sdl" --with-gui option
> +# List of typing engines, the default list enables compiling all of the
> +# available ones, as recorded on release 3.9.3
> +, typeEnginesChoices ? {
> +  xcore = true;
> +  xft = true;
> +  cairo = true;
> +}

```suggestion
, enableTypeEngines ? {
  xcore = true;
  xft = true;
  cairo = true;
}
```
