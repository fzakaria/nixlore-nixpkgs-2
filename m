From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [RFC] PHP should be compiled with ZTS or not ?
Date: Wed, 12 Jan 2022 15:52:31 +0000
Message-ID: <154774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154774
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I'm opening this RFC hoping to gather comments from the Apache and PHP maintainers.

We know that there are two ways to compile the PHP interpreter (_yeah there are many others but in this thread, only those flags are relevant_):
* `NTS`: Non-Thread Safe
* `ZTS`: Zend-Thread Safe

Me, as a PHP developer, I remember these rules:

* When PHP is meant to be used with `mod_php` in Apache -> it's better to use `ZTS`
* When PHP is meant to used with CGI/FASTCGI/Nginx/CommandLine -> It's better `NTS`

The default PHP in Nixos is built with `ZTS` and I think it should be `NTS`. `NTS` is also the default in many other distributions.

What's your point of view about that?

Relevant links:
* https://externals.io/message/65332
* https://github.com/oerdnj/deb.sury.org/issues/1419
* https://github.com/fossar/nix-phps/issues/63

CC:
* Apache maintainers: @lovek323
* PHP maintainers: @aanderse @etu @globin @ma27 @talyz

---
GitHub: https://github.com/NixOS/nixpkgs/issues/154774
