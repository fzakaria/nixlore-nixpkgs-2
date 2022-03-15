From: "ventosus" <ventosus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-music-kontrollers: init
Date: Tue, 15 Mar 2022 22:10:57 +0000
Message-ID: <106822.c1068517653@nixpkgs.nixlore.dev>
In-Reply-To: <106822@nixpkgs.nixlore.dev>
References: <106822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106822#issuecomment-1068517653
X-GitHub-Login: ventosus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi

Synthpod by default runs plugin guis in separate processes and thus *can* mix plugins with gtk2 and gtk3 and (qt4 xor qt5) guis in the same project. The build system only supports qt4 or qt5 though, not both at the same time.

The gtk/qt backends are optional as most plugin guis need a x11 backend.

EDIT:
The toolkits are not linked into the same app, which would make no sense. There are dedicated binaries to run the guis with communication to the main app via shared memory:

    synthpod_sandbox_gtk2  synthpod_sandbox_kx    synthpod_sandbox_show
    synthpod_sandbox_gtk3  synthpod_sandbox_qt5   synthpod_sandbox_x11
