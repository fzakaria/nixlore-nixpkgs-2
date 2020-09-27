From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/openldap: switch to slapd.d configuration with structured settings
Date: Sun, 27 Sep 2020 22:29:04 +0000
Message-ID: <94610.c699696140@nixpkgs.nixlore.dev>
In-Reply-To: <94610@nixpkgs.nixlore.dev>
References: <94610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94610#issuecomment-699696140
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I think all comments are addressed. Overall, I think it might be nice to keep the top-level `defaultSchemas` option, specifying `"cn=schema.includes" = [ ... ]` is tedious, but on the other hand only needs to be done once per config. Yes/no?

I'd also like some way of defaulting `olcDbDirectory` so it doesn't have to be explicitly specified, but can't think of a sensible way of doing this. As pointed out earlier, some database types don't persist to disk at all, and we'd have to find a way to avoid conflicts when multiple databases are present. Any suggestions?

Apart from those two points, I think this is ready to go now.
