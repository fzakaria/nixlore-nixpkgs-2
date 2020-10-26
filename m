From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: manual: Attrset examples do not render correctly, showing as JSON instead
Date: Mon, 26 Oct 2020 15:34:37 +0000
Message-ID: <101525.c716628134@nixpkgs.nixlore.dev>
In-Reply-To: <101525@nixpkgs.nixlore.dev>
References: <101525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101525#issuecomment-716628134
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before I go and fix that specific instance:

Is there a reason that it is that way, or did it just grow this way? (cc @edolstra)

`literalExample` is implemented with `_type = "literalExample"` (with DocBook rendering [here](https://github.com/NixOS/nixpkgs/blob/7898c75e7c42796dab160683db689fa54fbe929a/nixos/lib/make-options-doc/options-to-docbook.xsl#L66)):

https://github.com/NixOS/nixpkgs/blob/921287e7f07cda020efe341cc6f6f6ab58c23722/lib/options.nix#L218

and that seems to be the only use of `_type` for examples.

Thus, couldn't we change the default rendering such that if `_type` isn't set, the example is rendered as Nix instead of JSON? I'd argue that this should be the default, because most options are, Nix values. Where JSON is needed, `builtins.toJSON` could simply be used to turn it into a JSON string.
