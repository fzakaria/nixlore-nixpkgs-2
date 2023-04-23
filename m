From: "everlanes" <everlanes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/roundcube: fix remote postgresql server
Date: Sun, 23 Apr 2023 16:09:35 +0000
Message-ID: <227782.c1519101327@nixpkgs.nixlore.dev>
In-Reply-To: <227782@nixpkgs.nixlore.dev>
References: <227782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227782#issuecomment-1519101327
X-GitHub-Login: everlanes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The password file in my test environment has a trailing newline and it is working fine.

Parsing the password file like PostgreSQL would be nice, but also lead into a rabbit hole I don't want to enter: matching host, port and user against wildcards and config values, escaping the config values correctly, ignoring comment lines, etc. This sound quite error prone and not worth the effort.

I would suggest, to add a warning to the documentation, that only a single line and no comments are supportet. I could also replace `file_get_contents` with `file(..)[0]` to only read the first line.
