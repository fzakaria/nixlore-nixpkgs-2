From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Phosh does not start g-s-d
Date: Thu, 20 May 2021 12:51:26 +0000
Message-ID: <123735.c845086632@nixpkgs.nixlore.dev>
In-Reply-To: <123735@nixpkgs.nixlore.dev>
References: <123735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123735#issuecomment-845086632
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at https://gitlab.gnome.org/GNOME/gnome-flashback/-/merge_requests/17/diffs, we would probably “just” need:

- Add `X-GNOME-HiddenUnderSystemd` to `sm.puri.Phosh.desktop`
- Install `phosh.service` (and patch the paths there)
- Create `phosh.target` and ~~`gnome-session@phosh.target`~~ [`gnome-session@phosh.target.d/session.conf` drop-in](https://gitlab.gnome.org/GNOME/gnome-flashback/-/commit/489c7c8b2c632c1bb34059ac0814f47fa81b4b75)
- Use `--systemd` instead of `--builtin` gnome-session flag
