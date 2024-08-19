From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Openproject
Date: Mon, 19 Aug 2024 21:32:43 +0000
Message-ID: <191159.c2297494975@nixpkgs.nixlore.dev>
In-Reply-To: <191159@nixpkgs.nixlore.dev>
References: <191159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191159#issuecomment-2297494975
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> there's at least one current employee still using nix

@b12f would you mind making an introduction? happy to have them participate here or to contact me privately.

With the packaging + module now rough cut, I'll work on implementing options + sane defaults as needed and any input on best practices would be greatly appreciated!

I also have a few questions and ideas, e.g. around:

- making state directory configurable, so that I can get rid of this abomination: https://github.com/bendlas/openproject-nix/blob/6a9aab86770b8d06fb93ddfc7f84cb074e1da2b7/ruby/openproject.nix#L128-L129
- decompose entry points, particularly the `while true` loop in what's called "cron"
  - see https://github.com/opf/openproject/blob/6bd908009c8b3061ac72547f794c9894f8680af6/docker/prod/cron#L11
  - vs https://github.com/bendlas/openproject-nix/blob/6a9aab86770b8d06fb93ddfc7f84cb074e1da2b7/module.nix#L113-L124
