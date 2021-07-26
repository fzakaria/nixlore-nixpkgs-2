From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11: #127693
Date: Mon, 26 Jul 2021 21:00:07 +0000
Message-ID: <127711.c887022230@nixpkgs.nixlore.dev>
In-Reply-To: <127711@nixpkgs.nixlore.dev>
References: <127711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127711#issuecomment-887022230
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops sorry, I completely forgot about this, since the files are missing from 390.xx then probably the way to go is just add the assertion outlined in #127693 which I've done, though I don't really like the brittle nature of it.

Concerning the splitting of the script, I'm not really sure how much is split and/or shared between versions though I do agree it's getting pretty ugly. For the `installPhase` problem here, maybe it would work to dynamically construct the `builder.sh` using `substituteAll` with some version bounds.
