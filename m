From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: Set up XDG Base Directory environment variables
Date: Thu, 06 Apr 2023 18:50:09 +0000
Message-ID: <224525.c1499480718@nixpkgs.nixlore.dev>
In-Reply-To: <224525@nixpkgs.nixlore.dev>
References: <224525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224525#issuecomment-1499480718
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll describe the setup and symptoms in more detail.

The computer I'm using has two users.
System-wide, the shell is the default one (Bash).

My user has set `users.myname.shell = pkgs.fish;`. When logging in via TTY, `$HOME` isn't loaded before the other XDG envs. By launching `fish` inside it, though, this is fixed. Even without that, I can launch Plasma X11/Wayland just fine both via TTY and SDDM.

The other user however uses the default shell. When logging in via TTY, they have no problem. However, launching Plasma Wayland (and not X11) through SDDM, causes it to not load. Looking at `journalctl`, it's because the XDG envs aren't set up correctly.

@rnhmjoj Do you replicate these behaviors with the settings I just described?
