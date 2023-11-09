From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coffeegrindsize: init at unstable-2021-04-20
Date: Thu, 09 Nov 2023 07:49:55 +0000
Message-ID: <257017.rc1387605604@nixpkgs.nixlore.dev>
In-Reply-To: <257017.rc1387598094@nixpkgs.nixlore.dev>
References: <257017@nixpkgs.nixlore.dev> <257017.rc1387598094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257017#discussion_r1387605604
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/coffeegrindsize/default.nix b/pkgs/applications/misc/coffeegrindsize/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Detects the individual coffee grounds in a white-background picture to determine particle size distribution";
> +    mainProgram = "coffeegrindsize";
> +    homepage = "https://github.com/jgagneastro/coffeegrindsize";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ t4ccer ];
> +    platforms = platforms.linux;

That's okay. Only reason I'm asking is because the repository mentions that the application will also run on Macs:

> To open the application simply launch the .app file located at /App/dist/coffeegrindsize.app

You can always set `platforms = platforms.linux ++ platforms.darwin` or `platforms.unix` without testing if there is good reason to believe it will work on Macs or other unix systems. Maybe there is even a reasonable default set by buildPythonApplication (not sure about that).
