From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fcitx5 doesn't work on GNOME Wayland
Date: Wed, 07 Jul 2021 02:01:07 +0000
Message-ID: <129442.c875210154@nixpkgs.nixlore.dev>
In-Reply-To: <129442@nixpkgs.nixlore.dev>
References: <129442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129442#issuecomment-875210154
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As talking above, I think the problem is that when gnome starts, fcitx5
isn't started or the environment variable isn't passed, therefore
applications don't handle special action for input method.

You can open a pure terminal in gnome to have environment run in gnome,
for example, not loading any profiles and initial scripts like .bash_profile,
.bashrc and /etc/profile. Then run fcitx5-diagnose. Note, runing bash
--noprofile with a opened temrminal is useless, because the environment
variable in profiles are inherited.

By the way, I use xmonad without any desktop managers, and fcitx5 is
worked fine. So does my friend who uses KDE.

Seong Yong-ju ***@***.***> writes:

> **Describe the bug**
> Fcitx 5 don't work in browser apps run by the GNOME application launcher.
>
> **To Reproduce**
> Enable GNOME 4 & Fcitx 5.
>
> ```nix
> {
>   services.xserver = {
>     displayManager.gdm.enable = true;
>     desktopManager.gnome.enable = true;
>   };
>   i18n.inputMethod = {
>     enabled = "fcitx5";
>    fcitx5.addons = with pkgs; [ fcitx5-mozc ];
>   };
> }
> ```
>
> 1. Configure Fcitx with Mozc
> 1. Make sure no browser processes (ex. google-chrome, firefox) are not running
> 1. Open a browser app **via the GNOME application launcher**
> 1. **Can't enable Mozc in the browser session** (can't switch input method, can't make Mozc working even if we switch the input method by `fcitx5-remote`)
> 1. Kill the browser sessions
> 1. Open a browser app **via command line in a terminal**
> 1. This time we can make Mozc working
>
> **Expected behavior**
> Fcitx 5 & Mozc is working in a browser session run by the GNOME application launcher.
>
> **Notify maintainers**
> @poscat0x04 @Vonfry 
>
> **Metadata**
> ```
>  - system: `"x86_64-linux"`
>  - host os: `Linux 5.10.45, NixOS, 21.11.20210626.f84d5fb (Porcupine)`
>  - multi-user?: `yes`
>  - sandbox: `yes`
>  - version: `nix-env (Nix) 3.0pre20200829_f156513`
>  - channels(root): `""`
>  - channels(sei40kr): `"nixpkgs-21.05.1205.b72bde7c4a1"`
>  - nixpkgs: `/home/sei40kr/.nix-defexpr/channels/nixpkgs`
> ```
