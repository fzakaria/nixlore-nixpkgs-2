From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sundials: 5.3.0 -> 5.6.1
Date: Mon, 04 Jan 2021 13:18:38 +0000
Message-ID: <107286.c753969881@nixpkgs.nixlore.dev>
In-Reply-To: <107286@nixpkgs.nixlore.dev>
References: <107286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107286#issuecomment-753969881
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@idontgetoutmuch please don't build sundials manually via make, or via `nix-shell`. There can be anything leaking in from your global environment. This says very few about whether the actual attribute does build or not - a `nix-build -A sundials` in a checkout of this would provide much more insight.

I'm not sure about the state of sandboxing on darwin - you might want to remove any globally installed libraries first.
