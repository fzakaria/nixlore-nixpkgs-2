From: "sei40kr" <sei40kr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fcitx5 doesn't work on GNOME Wayland
Date: Thu, 08 Jul 2021 17:39:04 +0000
Message-ID: <129442.c876622531@nixpkgs.nixlore.dev>
In-Reply-To: <129442@nixpkgs.nixlore.dev>
References: <129442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129442#issuecomment-876622531
X-GitHub-Login: sei40kr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Vonfry 
> Is there a startup script for wayland like xprofile?

Basically, no.

We have 2 ways to set environment for Wayland session:
1. Write in `pam-environment` & let display manager read it (we should consider some people use no display manager)
1. Make a wrapper for desktop manager (just like Sway's `extraSessionCommands`)
