From: "psydvl" <psydvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bottles: return autoupdater
Date: Sat, 16 Jul 2022 22:47:29 +0000
Message-ID: <169493.rc922730596@nixpkgs.nixlore.dev>
In-Reply-To: <169493.rc922518279@nixpkgs.nixlore.dev>
References: <169493@nixpkgs.nixlore.dev> <169493.rc922518279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169493#discussion_r922730596
X-GitHub-Login: psydvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bottles/default.nix b/pkgs/applications/misc/bottles/default.nix
> @@ -95,6 +95,11 @@ python3Packages.buildPythonApplication rec {
>      makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
>    '';
>  
> +  passthru.updateScript = gitUpdater {
> +    inherit pname version;
> +    url = "https://github.com/bottlesdevs/Bottles.git";

We can't: src derivation don't provide it 
Look in message in spoiler above, I've print this derivation arguments 

Explanation: into last line of fetchFromGitHub only fetcherArgs pass into fetcher 
However, you can see passthru.gitRepoUrl passed into fetcher, but into fetcher itself passthru will ignored
