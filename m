From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord-screenaudio: init at 1.9.2
Date: Wed, 22 Nov 2023 02:55:15 +0000
Message-ID: <249670.rc1401443203@nixpkgs.nixlore.dev>
In-Reply-To: <249670.rc1398715037@nixpkgs.nixlore.dev>
References: <249670@nixpkgs.nixlore.dev> <249670.rc1398715037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249670#discussion_r1401443203
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord-screenaudio/default.nix b/pkgs/applications/networking/instant-messengers/discord-screenaudio/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    wrapQtAppsHook
> +    cmake
> +    pkg-config
> +    qtbase
> +    qtwebengine

It's good to enable it always, note that some ecosystem specific builders such as `buildRustPackage` and `buildPythonApplication` always enable it.

Check with 
```
$ nix eval ".#bash.strictDeps"
true
```
when in doubt.
