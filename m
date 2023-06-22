From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_gtk3_3.24.37_=E2=86=92_3.24.38?=
Date: Thu, 22 Jun 2023 10:42:33 +0000
Message-ID: <237452.c1602417601@nixpkgs.nixlore.dev>
In-Reply-To: <237452@nixpkgs.nixlore.dev>
References: <237452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237452#issuecomment-1602417601
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry it took too long for me to revisit this, hopefully we don't miss the next staging-next-23.05

> gtk3.24.37 modified freedesktop startup notifications (fixing it in some people's setups, ...)

Hmmm, I guess this is probably https://gitlab.gnome.org/GNOME/gtk/-/merge_requests/5443? :thought_balloon: 

> (..., breaking it in others). 3.24.38 includes a fix for the breaking people (specific to Wayland users using a compositor that doesn't support startup notifications).

And, I guess this is probably https://gitlab.gnome.org/GNOME/gtk/-/issues/5701 (and the fix https://gitlab.gnome.org/GNOME/gtk/-/merge_requests/5743)? Have you tried the MR via e.g. `system.replaceRuntimeDependencies`? :thinking: 

> Ideally would like a [backport] to 23.05.

I revisited most distro packaging and https://github.com/GNOME/gtk/compare/3.24.38...gtk-3-24, this should be fine to me, note that 3.24.38 is said to [cause regression](https://gitlab.gnome.org/GNOME/gtk/-/issues/5853) on darwin. Have no darwin access and don't know what the actual status is (cc darktable maintainers @cillianderoiste @flosse @mrVanDalo @paperdigits for confirmation since this is https://github.com/darktable-org/darktable/issues/14579) :woman_shrugging: 

Edit: @simplejack-src Or are you okay with just backporting https://gitlab.gnome.org/GNOME/gtk/-/merge_requests/5743, which should be very safe? - https://github.com/bobby285271/nixpkgs/commit/badf417ae232607d98cc69362a59f2648527e3b4
