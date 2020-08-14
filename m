From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xdg user directories not working by default
Date: Fri, 14 Aug 2020 17:36:43 +0000
Message-ID: <95276.c674184811@nixpkgs.nixlore.dev>
In-Reply-To: <95276@nixpkgs.nixlore.dev>
References: <95276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95276#issuecomment-674184811
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I would expect GLib to return some default value when xdg-user-dirs are not set but there does not seem to be a spec and GLib only does so for Desktop:

https://gitlab.gnome.org/GNOME/glib/-/blob/83a59e99ff816c1f3d7f92e7580d80b392883e49/glib/gutils.c#L2265-2278

Unlike xdg-user-dir, which falls back to home directory:

https://gitlab.freedesktop.org/xdg/xdg-user-dirs/-/blob/97ff189affdbf0d33c0f8e91d3fd5608f425ef96/xdg-user-dir-lookup.c#L181-185
