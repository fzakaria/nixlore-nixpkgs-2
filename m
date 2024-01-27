From: "avitex" <avitex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon: disable gnome ssh agent when gpg-agent is used for SSH
Date: Sat, 27 Jan 2024 07:08:09 +0000
Message-ID: <101616.c1913046662@nixpkgs.nixlore.dev>
In-Reply-To: <101616@nixpkgs.nixlore.dev>
References: <101616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101616#issuecomment-1913046662
X-GitHub-Login: avitex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The [gnome-keyring PAM module](https://github.com/NixOS/nixpkgs/blob/9b962429be9a6820ec1746a0e6350cfe98cc9bcf/nixos/modules/security/pam.nix#L310) gets enabled when the associated [gnome-keyring service](https://github.com/NixOS/nixpkgs/blob/468cb5980b56d348979488a74a9b5de638400160/nixos/modules/services/desktops/gnome/gnome-keyring.nix#L52) is by [one](https://github.com/NixOS/nixpkgs/blob/07978cddabe1ddce172b1376560add398750e2d3/nixos/modules/services/x11/desktop-managers/gnome.nix) [of](https://github.com/NixOS/nixpkgs/blob/c0c34eb75783e1d7b035015d207e5b3d742d26b3/nixos/modules/services/x11/desktop-managers/cinnamon.nix) [the](https://github.com/NixOS/nixpkgs/blob/468cb5980b56d348979488a74a9b5de638400160/nixos/modules/services/x11/desktop-managers/pantheon.nix) [many](https://github.com/NixOS/nixpkgs/blob/468cb5980b56d348979488a74a9b5de638400160/nixos/modules/programs/geary.nix) dependents that enable it. This starts the `gnome-keyring-daemon` which by default has the internal `SSH` component enabled. That component sets the `SSH_AUTH_SOCK` environment variable by both [pushing it](https://gitlab.gnome.org/GNOME/gnome-keyring/-/blob/master/daemon/gkd-glue.c#L61) over [DBUS to gnome-session](https://gitlab.gnome.org/GNOME/gnome-keyring/-/blob/master/daemon/dbus/gkd-dbus-environment.c#L42)[1] and via [`g_setenv`](https://gitlab.gnome.org/GNOME/gnome-keyring/-/blob/master/daemon/ssh-agent/gkd-ssh-agent-service.c#L394).
> 
> I have submitted a [PR to gnome-keyring](https://gitlab.gnome.org/GNOME/gnome-keyring/-/merge_requests/40) to allow [specifying the components that should be started in the daemon from the PAM module](https://github.com/avitex/nixpkgs/commit/7e760ee360da32795dfee51e4b0aaf6453a4af38)[2]. This will allow omitting the `SSH` component.
> 
> I think this could be part of the solution going forward without completely breaking things
> 
> [1] [org.gnome.SessionManager.Setenv](https://people.gnome.org/~mccann/gnome-session/docs/gnome-session.html#org.gnome.SessionManager.Setenv) [2] This configuration was just for testing

In respect to this issue, I've drafted a PR to disable the SSH component that's enabled in the gnome-keyring PAM module if `programs.gnupg.agent.enableSSHSupport == true`. See https://github.com/NixOS/nixpkgs/pull/284173
