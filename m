From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: fix `git stash drop` completions
Date: Thu, 28 Oct 2021 02:21:25 +0000
Message-ID: <143242.rc737972336@nixpkgs.nixlore.dev>
In-Reply-To: <143242.patch.41c7806df50a@nixpkgs.nixlore.dev>
References: <143242@nixpkgs.nixlore.dev> <143242.patch.41c7806df50a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143242#discussion_r737972336
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/default.nix b/pkgs/shells/zsh/default.nix
> @@ -21,6 +21,8 @@ stdenv.mkDerivation {
>    patches = [
>      # fix location of timezone data for TZ= completion
>      ./tz_completion.patch
> +    # This commit will be released with the next version of zsh
> +    ./fix-git-stash-drop-completions.patch

```suggestion
    (fetchpatch {
      name = "zsh-fix-git-stash-drop-completions.patch"
      url = "https://github.com/zsh-users/zsh/commit/754658aff38e1bdf487c58bec6174cbecd019d11.patch";
      sha256 = "sha256-ud/rLD+SqvyTzT6vwOr+MWH+LY5o5KACrU1TpmL15Lo=";
      excludes = [ "ChangeLog" ];
    })
```
