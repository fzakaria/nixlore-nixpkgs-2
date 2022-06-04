From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: markdown option docs
Date: Sat, 04 Jun 2022 17:46:26 +0000
Message-ID: <176146.c1146658053@nixpkgs.nixlore.dev>
In-Reply-To: <176146@nixpkgs.nixlore.dev>
References: <176146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176146#issuecomment-1146658053
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* added `literalMD` for examples and defaults
* fixed link handling and escaping
* keep `language` attrs on `programlisting` (no option uses this so far)
* added lists and emphasis

things we're not sure how to convert:
* `<option>`? probably best to turn them into local links
* `<replaceable>`? would suggest `<replaceable>X</replaceable> → «X»` since this matches how attrset placeholders are rendered
* `<note>`/`<warning>`/etc? nixos markdown has admonitions that would be useful here, maybe mistune can be made to support them with plugins/parser rules. haven't checked that yet
