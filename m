From: "bashfulrobot" <bashfulrobot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: _1password/_1password-gui ssh key support on NixOs (Gnome). 22.11
Date: Wed, 19 Apr 2023 00:29:34 +0000
Message-ID: <222991.c1513951592@nixpkgs.nixlore.dev>
In-Reply-To: <222991@nixpkgs.nixlore.dev>
References: <222991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222991#issuecomment-1513951592
X-GitHub-Login: bashfulrobot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What does your Nix config for 1Password look like? Are you seeing a Polkit pop-up or just a small allow access box (When I ran Fedora, the auth flow would go small approve/decline box, then polkit. On Nix I only ever see the Polkit authorization window)
> 
> This is what appears for me when I try to clone a GitHub repository.
> 
> ![image](https://user-images.githubusercontent.com/26559841/227732557-a61ada55-c70f-4fae-8673-112709f6d1aa.png)
> 
> In order to get 1Password to work I had to configure the following.
> 
> ```nix
> {
>   # Enable the 1Password CLI, this also enables a SGUID wrapper so the CLI can authorize against the GUI app
>   programs._1password = {
>     enable = true;
>   };
> 
>   # Enable the 1Passsword GUI with myself as an authorized user for polkit
>   programs._1password-gui = {
>     enable = true;
>     polkitPolicyOwners = ["matthew"];
>   };
> }
> ```

@gilacost I just followed this code snippet outside of home manager.

here is a [link to my code](https://github.com/bashfulrobot/nixos/blob/main/hosts/common/pkgs/1password.nix) if you want to look.
