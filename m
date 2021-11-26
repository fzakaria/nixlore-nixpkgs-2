From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `mkShell` alternative that doesn't include stdenv, for use with `direnv` or impure `nix develop`
Date: Fri, 26 Nov 2021 00:52:48 +0000
Message-ID: <147060.c979564245@nixpkgs.nixlore.dev>
In-Reply-To: <147060@nixpkgs.nixlore.dev>
References: <147060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147060#issuecomment-979564245
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting. That looks like it does something very similar to what I want. It does mean I can't trivially pull in `openssl` + `pkg-config` without managing `PKG_CONFIG_PATH` myself unfortunately, and I'd prefer to not even have `bash` in my path, but it still does most of what I want.

The `openssl` + `pkg-config` thing though is something that would be very helpful to be able to solve properly. I don't know if that's "do another `mkShell` variant that runs setup like normal and then fixes up `PATH` to omit stdenv packages" like what my local `cleanStdenv` wrapper attempts, or maybe something like a wrapper that runs a `mkShell` variant that records all the resulting env vars, and then pulls in the non-`PATH` vars into the shell and reconstructs `PATH` based on the selected packages. There's no immediately obvious answer here.
