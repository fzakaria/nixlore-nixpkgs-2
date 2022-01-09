From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracker: Unconditionally add checkInputs to nativeBuildInputs
Date: Sun, 09 Jan 2022 20:38:05 +0000
Message-ID: <154096.c1008382861@nixpkgs.nixlore.dev>
In-Reply-To: <154096@nixpkgs.nixlore.dev>
References: <154096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154096#issuecomment-1008382861
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Alternately, we could add a meson option to disable tests, which would also get rid of the check.

I don't think it can be disabled, since it got moved to [the main meson.build](https://gitlab.gnome.org/GNOME/tracker/-/blob/3.2.1/meson.build#L79) from the tests that you linked in https://gitlab.gnome.org/GNOME/tracker/-/commit/51ca035697a4cdbf8bf6849cc67dc8d462358a05.

> I would probably go about it by adding `checkInputs` to `nativeBuildInputs` unconditionally (with an explanatory comment).

For the reason above, I think this is the correct choice. Let me amend the commit.
