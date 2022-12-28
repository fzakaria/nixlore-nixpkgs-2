From: "chpatrick" <chpatrick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome.gnome-flashback: fix crash on start due to not finding .desktops
Date: Wed, 28 Dec 2022 18:29:25 +0000
Message-ID: <208060.c1366842048@nixpkgs.nixlore.dev>
In-Reply-To: <208060@nixpkgs.nixlore.dev>
References: <208060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208060#issuecomment-1366842048
X-GitHub-Login: chpatrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that there was an error in the journal where gnome-flashback
can't find ibus-daemon and this seemed to fix it, but it's not related to
the crash.

On Wed, Dec 28, 2022, 19:01 Jan Tojnar ***@***.***> wrote:

> ***@***.**** commented on this pull request.
> ------------------------------
>
> In pkgs/desktops/gnome/misc/gnome-flashback/default.nix
> <https://github.com/NixOS/nixpkgs/pull/208060#discussion_r1058513115>:
>
> >                  --set-default XDG_CURRENT_DESKTOP 'GNOME-Flashback:GNOME' \
> +                --prefix PATH : '${lib.makeSearchPath "bin" [ ibus ]}' \
>
> Is this just done to silence a warning that will disappear when user
> enables ibus in their configuration?
>
> i18n.inputMethod.enabled = "ibus";
> i18n.inputMethod.ibus.engines = with pkgs.ibus-engines; [ mozc ];
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/208060#pullrequestreview-1231851989>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAGLJT6FJO7SWP5XEHH7RUDWPR57VANCNFSM6AAAAAATK6LZQY>
> .
> You are receiving this because you authored the thread.Message ID:
> ***@***.***>
>
