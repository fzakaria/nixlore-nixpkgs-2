From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stunnel: Make free-form
Date: Fri, 11 Mar 2022 21:52:43 +0000
Message-ID: <152065.c1065566933@nixpkgs.nixlore.dev>
In-Reply-To: <152065@nixpkgs.nixlore.dev>
References: <152065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152065#issuecomment-1065566933
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@martinetd - Unfortunately, the stunnel configuration format is [kind of a mess](https://github.com/mtrojnar/stunnel/blob/master/src/options.c).  It is much less sophisticated than INI or TOML.  For example, it doesn't have any notion of quoting and escaping.  Given a section name with a `]` in it, the INI generator will escape it: `[The \] Section]`.  Stunnel doesn't parse this way, and generating configuration as if it would be parsed this way would be confusing to users.  The INI generator can be configured not to do this, and configured to use "yes" and "no" instead of "true" and "false", and  we could remove keys with null values before handing off to the generator, and so on, but by that point it's just as much configuration-code to interface with the generator library as to just generate it directly, and requires future maintainers to read much more configuration-code to understand what's going on.

I added a brief note to the configuration generator with this rationale.
