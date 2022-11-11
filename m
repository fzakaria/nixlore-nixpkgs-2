From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cotp: init at 1.1.0
Date: Fri, 11 Nov 2022 23:09:26 +0000
Message-ID: <200434.rc1020605558@nixpkgs.nixlore.dev>
In-Reply-To: <200434.rc1019705631@nixpkgs.nixlore.dev>
References: <200434@nixpkgs.nixlore.dev> <200434.rc1019705631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200434#discussion_r1020605558
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cotp/default.nix b/pkgs/applications/misc/cotp/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    ++ lib.optionals stdenv.isDarwin [AppKit];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/replydev/cotp";
> +    description = "Trustworthy, encrypted, command-line TOTP/HOTP authenticator app with import functionality";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [davsanchez];
> +    platforms = ["x86_64-linux" "aarch64-darwin"];

In that case you should remove that line, this will default to `platforms.unix`. 

There's a CI bot called @ofborg which will build for specified platforms in the scope of your PR. You can check the build status in the "Checks" section to confirm that all builds succeeded, that way you don't have to necessarily have a direct access to all platforms. If something failed and you don't know how to fix that, you can just set `meta.broken` and specify the failing platform or ask around for help.
