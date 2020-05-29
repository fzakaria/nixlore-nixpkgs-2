From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: deterministic .desktop file
Date: Fri, 29 May 2020 20:09:40 +0000
Message-ID: <89179.r421256603@nixpkgs.nixlore.dev>
In-Reply-To: <89179@nixpkgs.nixlore.dev>
References: <89179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89179#pullrequestreview-421256603
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The diff LGTM.

This is a bit of an interesting case as this should only work with a login/display manager since they use only the desktop entries from the NixOS configuration. Luckily this is, apart from very special edge-cases, the only situation we care about.
(For normal desktop entries this shouldn't make a difference in this use-case since the user is already logged in the desktop file from `~/.nix-profile/share/applications/` should take precedence over the one in `/run/current-system/sw/share/applications/`.)

However, the big issue I see here is that, in theory, this should fix your use case but "break" the `home-manager` module. This is because the `home-manager` module also implements the options from the NixOS module [link](https://github.com/rycee/home-manager/blob/f90b86b5771df940f063988b08211f9c7a895551/modules/services/window-managers/i3-sway/sway.nix#L288) (including e.g. `extraSessionCommands`). And then we should use Sway from the user's path (`home-manager`) instead of the NixOS module. But please note that I didn't actually test my theory, so I might have missed something.

---

I think we should resolve this issue together with the `home-manager` maintainers. I believe the correct solution would be to enable Sway system-wide (`programs.sway.enable` - see https://github.com/NixOS/nixpkgs/pull/89019#issuecomment-634845631) and configure the rest though the `home-manager` module. If the `home-manager` maintainers agree with this we should document it in the `enable` option of the `home-manager` module.

cc @alexarice, @cole-h, @nurelin (module) @rycee (home-manager): What do you think?
