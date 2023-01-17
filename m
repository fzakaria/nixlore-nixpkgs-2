From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kitty: unbreak on `x86_64-darwin` and fix build failure on all systems due to Bash update in `nixpkgs`
Date: Tue, 17 Jan 2023 01:02:20 +0000
Message-ID: <211135.rc1071655397@nixpkgs.nixlore.dev>
In-Reply-To: <211135.patch.3b1880dd14ec@nixpkgs.nixlore.dev>
References: <211135@nixpkgs.nixlore.dev> <211135.patch.3b1880dd14ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211135#discussion_r1071655397
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/kitty/default.nix b/pkgs/applications/terminal-emulators/kitty/default.nix
> @@ -80,6 +75,12 @@ buildPythonApplication rec {
>    outputs = [ "out" "terminfo" "shell_integration" ];
>  
>    patches = [
> +    # Fix clone-in-kitty not working on bash >= 5.2

```suggestion
    # Fix clone-in-kitty not working on bash >= 5.2. Can be removed on kitty release > 0.26.5.
```
