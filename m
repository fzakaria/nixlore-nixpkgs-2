From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Use wrapQtApp in puddletag
Date: Tue, 05 Jan 2021 16:31:04 +0000
Message-ID: <103093.rc552045453@nixpkgs.nixlore.dev>
In-Reply-To: <103093.r561940921@nixpkgs.nixlore.dev>
References: <103093@nixpkgs.nixlore.dev> <103093.r561940921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103093#discussion_r552045453
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/puddletag/default.nix b/pkgs/applications/audio/puddletag/default.nix
> @@ -24,6 +27,11 @@ python3Packages.buildPythonApplication rec {
>  
>    dontStrip = true;  # we are not generating any binaries
>  
> +  postFixup = ''
> +    wrapPythonPrograms
> +    wrapQtApp $out/bin/puddletag

In general this change makes sense, though I don't know why some people say the package works for them without this change. You should also unmark it as broken and we'll see that your change is justified :).

In anyway, you should avoid double wrapping with:

```nix
  preFixup = ''
    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
  ''
```

Instead of the command `wrapQtApp`. I'm also surprised that you need `wrapPythonPrograms` as well - it should be handled by the builder automatically..
