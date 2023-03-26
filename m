From: "matthewpi" <matthewpi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: _1password/_1password-gui ssh key support on NixOs (Gnome). 22.11
Date: Sun, 26 Mar 2023 19:23:41 +0000
Message-ID: <222991.c1484197700@nixpkgs.nixlore.dev>
In-Reply-To: <222991@nixpkgs.nixlore.dev>
References: <222991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222991#issuecomment-1484197700
X-GitHub-Login: matthewpi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> error: The option `home-manager.users.dustin.programs._1password' does not exist. Definition values:
>        - In `/nix/store/4andacf3b8sgk7qq59fz8xmrax3p0fkj-source/configs/programs/1password.nix':
>            {
>              enable = true;
>            }
> ```

You will need to configure 1Password outside of home-manager.  Home-manager doesn't have a 1Password module nor do I believe it can add polkit policies or enable SUID wrappers.

In the config you linked you will also need to change `polkitPolicyOwners` to include your username, as you left it with mine :)
