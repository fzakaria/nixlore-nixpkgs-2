From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking Issue] `__structuredAttrs` TODOs and FIXMEs
Date: Tue, 26 May 2026 20:26:53 +0000
Message-ID: <205690.c4548516096@nixpkgs.nixlore.dev>
In-Reply-To: <205690@nixpkgs.nixlore.dev>
References: <205690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205690#issuecomment-4548516096
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would just prefer for us to not pack JSON in JSON string or write unnecessary temporary files during builds

Yeah, that's essentially the same reason #498932 is blocked; it's better to pass in actual nix values and read from `NIX_ATTRS_JSON_FILE` when working with JSON anyway.

In that _specific_ PR, we have the complication of also wanting to discard accidental derivation references in the `options` attrset, so it may prove simpler to do `optionsJson = unsafeDiscardStringContext (toJSON options)`.
