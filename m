From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Implement splitString using builtins.split
Date: Sun, 18 Oct 2020 11:51:09 +0000
Message-ID: <100953.rc507113021@nixpkgs.nixlore.dev>
In-Reply-To: <100953.r511136254@nixpkgs.nixlore.dev>
References: <100953@nixpkgs.nixlore.dev> <100953.r511136254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100953#discussion_r507113021
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/default.nix b/lib/default.nix
> @@ -90,7 +90,7 @@ let
>        concatImapStringsSep makeSearchPath makeSearchPathOutput
>        makeLibraryPath makeBinPath optionalString
>        hasInfix hasPrefix hasSuffix stringToCharacters stringAsChars escape
> -      escapeShellArg escapeShellArgs replaceChars lowerChars
> +      escapeShellArg escapeShellArgs escapeRegex replaceChars lowerChars

I don't like the pattern of exposing all functions under `lib.*` when they are also namespaced under `lib.strings.*`. So I think it's best to not continue with this by not adding `escapeRegex` here.
