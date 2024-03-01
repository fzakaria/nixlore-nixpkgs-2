From: "rprije" <rprije@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 1password op commandline no longer works since desktop app integration was introduced
Date: Fri, 01 Mar 2024 05:53:33 +0000
Message-ID: <258139.c1972559242@nixpkgs.nixlore.dev>
In-Reply-To: <258139@nixpkgs.nixlore.dev>
References: <258139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258139#issuecomment-1972559242
X-GitHub-Login: rprije
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh, there already is a CLI module. You can enable it with `programs._1password.enable = true`. Back when I read this I was either not thinking clearly, or I assumed that you were installing with the modules.
> 
> In fact, reviewing the thread, it looks like you're not using the module in either case. You can add these lines to `configuration.nix`:
> 
> ```
>   programs._1password-gui.enable = true;
>   programs._1password.enable = true;
> ```
> 
> And, if you want to unlock 1Password with the system unlock:
> 
> ```
>   programs._1password-gui.polkitPolicyOwners = [ "your-username-here" ];
> ```

This turned out to be my problem. Enabling these has fixed my `op` command line and improved my overall experience with the GUI integrating better with the Chrome extension among other things. Thank you so much! I'm closing this issue out.
