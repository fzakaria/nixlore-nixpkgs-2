From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] espanso: 0.7.3 -> 2.1.8
Date: Wed, 10 May 2023 19:27:28 +0000
Message-ID: <231062.c1542695482@nixpkgs.nixlore.dev>
In-Reply-To: <231062@nixpkgs.nixlore.dev>
References: <231062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231062#issuecomment-1542695482
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I experimented with weston within X11 to determine what is going on with the Wayland build. The `NO_X11` envvar was defunct because `cargo-make` was not used within the build. Cargo is used directly, so I have made sure `buildFeatures` follows the parameters that the cargo-make config (`Makefile.toml`) uses.

`espanso` does not support building with support for both X11 and Wayland as I presumed it did before (due to `NO_X11` still working for X11 earlier :sweat_smile:). So I removed the `x11Support` option. I made the default to not use wayland, as that is the default for espanso.

Should there be an `espanso-wayland` that overrides `waylandSupport = true`? I wasn't able to find conventions for Wayland support in nixpkgs.
