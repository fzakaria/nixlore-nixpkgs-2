From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: markdown transition fixes
Date: Sat, 31 Dec 2022 15:58:01 +0000
Message-ID: <208407.c1368245290@nixpkgs.nixlore.dev>
In-Reply-To: <208407@nixpkgs.nixlore.dev>
References: <208407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208407#issuecomment-1368245290
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A possible alternative to adding more *MD variants would be to treat mdDoc as a generic Markdown marker

had thought about that, but that would somewhat violate the current invariant that mdDoc wraps only text. it'd be okay here because it's immediately unwrapped again, but we'd rather avoid that inconsistency. (mkEnableOption uses this approach instead of an *MD variant because there mdDoc *does* wrap only text)

> But for now, maybe we can just use specialArgs._moduleVisible and set _module.*.visible based on that?

certainly, but we'd still want a more elaborate name for the new specialArg just to be extra safe there's no collisions with users.
