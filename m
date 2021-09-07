From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix default pager environment
Date: Tue, 07 Sep 2021 10:44:01 +0000
Message-ID: <128916.rc703396705@nixpkgs.nixlore.dev>
In-Reply-To: <128916.rc663989291@nixpkgs.nixlore.dev>
References: <128916@nixpkgs.nixlore.dev> <128916.rc663989291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128916#discussion_r703396705
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/environment.nix b/nixos/modules/programs/environment.nix
> @@ -18,7 +18,8 @@ in
>  
>      environment.variables =
>        { NIXPKGS_CONFIG = "/etc/nix/nixpkgs-config.nix";
> -        PAGER = mkDefault "less -R";
> +        PAGER = mkDefault "less";
> +        LESS = mkDefault "-R";

I don't expect too much trouble from Git here.

The flags that will be disabled are: (man less)

```
       -F or --quit-if-one-screen
              Causes less to automatically exit if the entire file can be displayed on the first screen.

       -S or --chop-long-lines
              Causes lines longer than the screen width to be chopped (truncated) rather than wrapped.  That is, the portion of a long line that does not fit in the screen width is not displayed until you press RIGHT-ARROW.  The default is to wrap long lines;  that
              is, display the remainder on the next line.

       -X or --no-init
              Disables sending the termcap initialization and deinitialization strings to the terminal.  This is sometimes desirable if the deinitialization string does something unnecessary, like clearing the screen.
```

These changes are not as drastic as `-R`, which is kept.

The previous discussion mentioned that most distros set `PAGER` and `LESS`, which leads me to believe that this 'breaking change' is a net improvement.
