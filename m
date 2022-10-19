From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docbook to CommonMark Best Practices
Date: Wed, 19 Oct 2022 08:41:01 +0000
Message-ID: <105243.c1283642328@nixpkgs.nixlore.dev>
In-Reply-To: <105243@nixpkgs.nixlore.dev>
References: <105243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105243#issuecomment-1283642328
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [RFC 0072](https://github.com/NixOS/rfcs/blob/8bb86f8bddd98deb3c03c5698d5eff0b9072d0a7/rfcs/0072-commonmark-docs.md#choice-of-format) explicitly mentions the use of extensions, which implies that rendering on GitHub is a non-goal. It also explicitly mentions that HTML should be avoided.

We also already have a tooling ([pandoc filters](https://github.com/NixOS/nixpkgs/blob/1da984855d67ade16a4a25bc812705fbfe033973/nixos/doc/manual/md-to-db.sh#L14-L25) and [various](https://github.com/NixOS/nix/blob/a324e9a5c84a144b824303064220463977c63c73/doc/manual/anchors.jq) [tool-specific](https://github.com/NixOS/nixpkgs/blob/c719831505b684588b87fe8367f26143dc4e2fee/nixos/lib/make-options-doc/mergeJSON.py#L101) [parsers](https://github.com/pennae/nix-doc-munge/blob/bb8ae4f61be6dcb1d59ca6c9f5b2fbf76df8f672/src/main.rs)) that allow transformations of the current format, as documented in the Nixpkgs manual. So I do not think there should be need to introduce yet another syntax, especially one going against the settled RFC.

Edit: Just randomly clicked on the `#` link next to a heading on your srht example and it creates anchors like this: `a-hreffunction-library-libattrsetattrbypath-example-value-existsextracting-a-value-from-a-nested-attribute-setaa-idfunction-library-libattrsetattrbypath-example-value-existsa` :scream_cat:
