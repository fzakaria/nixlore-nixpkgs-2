From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wine: Fix missing X11 libraries for Wayland build
Date: Mon, 18 Sep 2023 11:37:33 +0000
Message-ID: <255835.c1723231770@nixpkgs.nixlore.dev>
In-Reply-To: <255835@nixpkgs.nixlore.dev>
References: <255835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255835#issuecomment-1723231770
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm also unsure why `isLinux` checked, line 130 has shows X11 also working on darwin, But I'm not sure on how X11 works on there to comment further.

There’s a fully functional Mac driver that uses Cocoa. It would increase the closure size unnecessarily to include X11 support when it’s almost never something Darwin users should want. Perhaps instead it should be gated on a feature flag (such as `x11Support`, defaulted to `isLinux`), so if you *really* want X11 support, you can enable it on your build.
