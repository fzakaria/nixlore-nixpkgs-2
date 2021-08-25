From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keycloak service is broken in recent nixpkgs
Date: Wed, 25 Aug 2021 11:38:12 +0000
Message-ID: <135313.c905421903@nixpkgs.nixlore.dev>
In-Reply-To: <135313@nixpkgs.nixlore.dev>
References: <135313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135313#issuecomment-905421903
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried to reproduce this issue without any "luck". I started with the first commit you referenced, imported a copy of my production database, upgraded to the second commit and then to the latest master, and everything just worked as expected.

The error in your log seems to be due to Keycloak being forced to quit early in its boot process, for some reason. The subsequent start seems to be just fine, though. I can see that you're using PostgreSQL 13.3. If you previously used an older version, did you manually migrate to 13? Just switching to a newer version of PostgreSQL, without migrating the data, would give you an empty database, so that's why I'm asking.
