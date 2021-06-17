From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontconfig: 2.13.92 -> 2.13.93
Date: Thu, 17 Jun 2021 16:58:10 +0000
Message-ID: <127212.c863405422@nixpkgs.nixlore.dev>
In-Reply-To: <127212@nixpkgs.nixlore.dev>
References: <127212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127212#issuecomment-863405422
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://gitlab.freedesktop.org/fontconfig/fontconfig/-/compare/2.13.92...2.13.93

Interesting commits:

- Take effect sysroot functionality to the default config file

  Likely not an issue for us – from the message, it seems like it is only affected by environment variable. Unless FcConfigGetSysRoot returns $out.

- Fix cache conflicts on OSTree based system 

  We also reset mtime IIRC but we generate cache ourselves so hopefully, this is not issue. I think the cache is loaded at program start-up so it should not affect us anyway.

  Or are cache rebuilds supposed to be reflected at app at runtime?

- Add Meson build system

  Do we want to switch now or later?

- Make more clearer the license terms

  Still a mess, probably nothing to do for now.
