From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xash3d: init at unstable-2023-06-13
Date: Mon, 31 Jul 2023 18:45:59 +0000
Message-ID: <238392.rc1279735821@nixpkgs.nixlore.dev>
In-Reply-To: <238392.rc1271474763@nixpkgs.nixlore.dev>
References: <238392@nixpkgs.nixlore.dev> <238392.rc1271474763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238392#discussion_r1279735821
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/xash3d/wrapper.nix b/pkgs/games/xash3d/wrapper.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +    export LD_LIBRARY_PATH=${xash3d-unwrapped}/lib/xash3d
> +
> +    exec ${xash3d-unwrapped}/bin/xash3d -game ${gamedir} $flags_dll $flags_clientlib "$@"
> +  '';
> +in symlinkJoin {
> +  name = "xash3d-${name}";
> +  paths = [ wrapper ];

From what I understood runCommand is just for running a command once at build time. But this here is, as the file name suggests, a wrapper script that is run each time the game is run. I think I could also just use writeShellScriptBin directly, but the problem is that it doesn't have any meta attribute. And since the wrapper is what people are going to install in the end, it's important to have a meta with description and all that. Especially that in the longDescription I'm explaining how to run the game, important stuff that you can't just leave out. The only solution I found right now is symlinkJoin, but if you have a better one I'm interested.
