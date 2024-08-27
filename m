From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: Support fileSystems.<name>.depends with fstab-generator
Date: Tue, 27 Aug 2024 20:35:24 +0000
Message-ID: <233707.c2313478538@nixpkgs.nixlore.dev>
In-Reply-To: <233707@nixpkgs.nixlore.dev>
References: <233707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233707#issuecomment-2313478538
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nikstur I updated this with a little bit of tweaking to the overlay fs stuff. The `depends` functionality should be the same on systemd initrd, with *slightly* better behavior in scripted initrd. While testing with scripted, I noticed it doesn't work with the ro overlays, so I just added an assertion to disallow that, rather than trying to implement it.

(I also nixfmt'd some of this, so forgive the reformatting).
