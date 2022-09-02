From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gzdoom: Fix kdialog not found
Date: Fri, 02 Sep 2022 21:18:01 +0000
Message-ID: <187713.c1235905355@nixpkgs.nixlore.dev>
In-Reply-To: <187713@nixpkgs.nixlore.dev>
References: <187713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187713#issuecomment-1235905355
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a [check](https://github.com/ZDoom/gzdoom/blob/0eae1b9be25dd242ee3cb9d5ced519de2af832b8/src/common/platform/posix/sdl/i_system.cpp#L91) for KDE session which is used [here](https://github.com/ZDoom/gzdoom/blob/0eae1b9be25dd242ee3cb9d5ced519de2af832b8/src/common/platform/posix/sdl/i_system.cpp#L120). KDE session is also checked [here](https://github.com/ZDoom/gzdoom/blob/eb94f81a83294024bf87fba8d437042fc07eba7c/src/common/platform/posix/sdl/crashcatcher.c#L369). There are also checks for GTK/GNOME with a fallback to an SDL window. I think it would be better to leave it up to user to provide the required messaging window implementation and not just hardcode only the KDE support.

Or we can unset these environment variables in the wrapper to force gzdoom to use the SDL implementation (which I don't think would be a great solution either).
