From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash-completion: fix build on darwin (#107768)
Date: Tue, 29 Dec 2020 17:52:55 +0000
Message-ID: <107813.c752182422@nixpkgs.nixlore.dev>
In-Reply-To: <107813@nixpkgs.nixlore.dev>
References: <107813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107813#issuecomment-752182422
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Because all these packages depend on bash-completions, presumably because they ship their own. That's why it's targeted at staging rather than master

no, it's because dconf  "links" against it for some reason, thus gets used as a build dependencies in a lot of glib / gnome related projects.

EDIT: Nevermind, they do a check to see how they need to export the bash-completions: https://gitlab.gnome.org/GNOME/dconf/-/blob/master/meson.build#L51
