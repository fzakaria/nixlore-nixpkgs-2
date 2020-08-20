From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] littlegptracker: init at unstable-2019-04-14
Date: Thu, 20 Aug 2020 09:14:42 +0000
Message-ID: <91766.rc473799768@nixpkgs.nixlore.dev>
In-Reply-To: <91766.rc473000713@nixpkgs.nixlore.dev>
References: <91766@nixpkgs.nixlore.dev> <91766.rc473000713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91766#discussion_r473799768
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/littlegptracker/default.nix b/pkgs/applications/audio/littlegptracker/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +    '';
> +    homepage = "http://www.littlegptracker.com/";
> +    downloadPage = "http://www.littlegptracker.com/download.php";
> +    license = licenses.bsd3;
> +    maintainers = with maintainers; [ fgaz ];
> +    platforms = platforms.all;
> +    # Cannot recognize Foundation, help appreciated
> +    broken = stdenv.isDarwin;

Sorry, `-framework Foundation` not `CoreFoundation`. 2 different Darwin packages it seems…

Although looking at the CI log, it seems to be unable to find the *headers*, so those LDFLAGS prolly won't change a thing at this point. I don't know a thing about Apple LLVM and Darwin Frameworks…

Maybe adding it to the CFLAGS might help? If not, you could try adding an include path into that framework instead. Something like `-isystem ${Foundation}/Library/Frameworks/Foundation.framework/Headers`? Just guesstimating, don't have a Darwin machine to test either.
