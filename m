From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hidpi: remove
Date: Tue, 21 Mar 2023 11:55:05 +0000
Message-ID: <222236.r1350267217@nixpkgs.nixlore.dev>
In-Reply-To: <222236@nixpkgs.nixlore.dev>
References: <222236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222236#pullrequestreview-1350267217
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm not sure I understand the intent behind splitting/renaming the option; is it to avoid issues for users who have it enabled despite not having an hiDPI screen?

- [x] The release note (and message on the old option) should IMO clarify this wasn't just a rename, and mention both `fonts` and `xorg` options.

- [ ] Regarding the `fonts` option's name, "very high DPI" is pretty subjective and may change over time. (Apparently the confusion was due to people having diverging opinions about whether a given display was "high DPI" ?) 
As such I'd recommend using a more-specific name like `fonts.displayOver200DPI`.

- [x] The `fonts` option should probably keep the comment referring to `fontconfig.nix` for the choice of defaults.

In general, good call on splitting this.  :+1: 
I had avoided doing so to minimize disruption, but since the option was enabled on systems which didn't necessarily match the documented purpose, it's not unlikely those users desired only a subset of what it did.
