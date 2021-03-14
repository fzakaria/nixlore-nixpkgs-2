From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gupnp-igd: 0.2.5 -> 1.2.0
Date: Sun, 14 Mar 2021 00:32:22 +0000
Message-ID: <116118.c798807983@nixpkgs.nixlore.dev>
In-Reply-To: <116118@nixpkgs.nixlore.dev>
References: <116118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116118#issuecomment-798807983
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diffing the outputs, `Requires: gupnp-1.2` in the pc file changed to `Requires.private: glib-2.0 >=  2.38, gobject-2.0 >=  2.38, gupnp-1.2 >=  1.2.0, gssdp-1.2 >=  1.2.0, gthread-2.0`.

Looking at the includes in the headers, I would expect `glib` and `gobject` in `Requires`. But it probably will not cause issues for us because anything linking against gupnp will probably also link against glib.
