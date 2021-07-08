From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fcitx5 doesn't work on GNOME Wayland
Date: Thu, 08 Jul 2021 02:06:19 +0000
Message-ID: <129442.c876061842@nixpkgs.nixlore.dev>
In-Reply-To: <129442@nixpkgs.nixlore.dev>
References: <129442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129442#issuecomment-876061842
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please check https://github.com/fcitx/fcitx5/issues/292#issuecomment-864396920.  
Wayland support is in progress and you may need xwayland now.  


On 2021年7月8日 at 06:19:20, Seong Yong-ju ***@***.******@***.***)) wrote:

> environment.sessionVariables = { NIX_PROFILES = "${concatStringsSep " " (reverseList config.environment.profiles)}"; GTK_IM_MODULE = "fcitx"; QT_IM_MODULE = "fcitx"; XMODIFIERS = ***@***.***=fcitx"; };
>  
>  
> This works great for me!
>  
> Use environment.sessionVariables to export GTK_IM_MODULE, QT_IM_MODULE, XMODIFIERS because Wayland session doesn't read set-environment
> Export NIX_PROFILES, NIX_USER_PROFILE_DIRS, and other Nix basic variables in pam-environment
>  
>  
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub(https://github.com/NixOS/nixpkgs/issues/129442#issuecomment-875972207), or unsubscribe(https://github.com/notifications/unsubscribe-auth/AA2BI77XIZ7YSRKDHP5LNDLTWTHGRANCNFSM474XCIKA).
>  
>  
>
