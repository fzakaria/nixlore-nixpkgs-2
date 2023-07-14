From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] collision: init at 3.5.0
Date: Fri, 14 Jul 2023 17:24:35 +0000
Message-ID: <242681.c1636161417@nixpkgs.nixlore.dev>
In-Reply-To: <242681@nixpkgs.nixlore.dev>
References: <242681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242681#issuecomment-1636161417
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It’s failing to link on Darwin because gi-crystal is mangling the library names for pkg-config (e.g., gio should be `gio-2.0`, but it’s just `-2.76`). If I manually fix those to see if it links, it does, but the app doesn’t work.

Before marking it broken, I want to see if I can fix the generator and add `desktopToDarwinBundle` as `nativeBuildInput`.
