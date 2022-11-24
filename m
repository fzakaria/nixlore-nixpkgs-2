From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/attrsets: Add more ways to map over/to attrsets
Date: Thu, 24 Nov 2022 12:24:15 +0000
Message-ID: <197004.rc1031452807@nixpkgs.nixlore.dev>
In-Reply-To: <197004.patch.5f0406503f04@nixpkgs.nixlore.dev>
References: <197004@nixpkgs.nixlore.dev> <197004.patch.5f0406503f04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197004#discussion_r1031452807
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -339,6 +339,47 @@ rec {
> [...]
> +
> +     Example:
> +       imap0Attrs (i: name: value: value + i)
> +          { a = 1; b = 1; c = 1; }
> +       => { a = 2; b = 3; c = 4; }
> +  */
> +  imap1Attrs = f: set:
> +    listToAttrs (imap1 (i: attr: nameValuePair attr (f i attr set.${attr})) (attrNames set));

I don't think we need that. You can just do ``imap0Attrs (i: name: value: value + i+1)`` instead.
