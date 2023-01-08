From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aaxtomp3: use resholve not PATH
Date: Sun, 08 Jan 2023 23:30:35 +0000
Message-ID: <209620.rc1064220424@nixpkgs.nixlore.dev>
In-Reply-To: <209620.rc1064186642@nixpkgs.nixlore.dev>
References: <209620@nixpkgs.nixlore.dev> <209620.rc1064186642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209620#discussion_r1064220424
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/aaxtomp3/default.nix b/pkgs/applications/audio/aaxtomp3/default.nix
> @@ -36,17 +27,51 @@ stdenv.mkDerivation rec {
> [...]
>    '';
>  
> +  solutions.default = {
> +    scripts = [
> +      "bin/aaxtomp3"
> +      "bin/interactiveaaxtomp3"
> +    ];
> +    interpreter = "${bash}/bin/bash";

I have wondered this myself, but my current thinking is: I'm leery of it given the lack of clear documentation on how the runtimeShell attr is set and what it's for. 

I have a hard time convincing myself there are cases where we'd want the shell that interprets most packages to potentially change to a shell it wasn't written for. 

I can imagine choosing a canonical /bin/sh and changing which package it points to, but runtimeShell will be full bash.

I can imagine deciding to change the interpreter for scripts internal to nixpkgs (my best guess at what runtimeShell is for) and then fixing whatever is broken by doing so, but that wouldn't apply to packages.
