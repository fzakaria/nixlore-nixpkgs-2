From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: Re-enable database encryption, fixes SQLCipher
Date: Tue, 11 May 2021 21:13:25 +0000
Message-ID: <117555.c839175328@nixpkgs.nixlore.dev>
In-Reply-To: <117555@nixpkgs.nixlore.dev>
References: <117555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117555#issuecomment-839175328
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I finally wanted to get this merged (wanted to test first if it's possible to keep the data) but this seems to be broken again. I've tested it with #122627 on top of NixOS unstable and the test still fails (the output indicating that it's still unencrypted: `/home/alice/.config/Signal/sql/db.sqlite: SQLite 3.x database, last written using SQLite version 3035002`).

I'll mark it as a draft so that we don't accidentally merge it before we have a proper fix.
Before I wrote the NixOS VM test I wanted to disallow any references to `sqlite` but other dependencies pull it in as well - so I guess that's the issue.

On a side note: Signal-Desktop sucks, especially with this `sqlcipher` stuff (sorry but I'm so frustrated which is also why it took me so long to test this...).
