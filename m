From: "cript0nauta" <cript0nauta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/miniflux: add database.* options
Date: Fri, 26 Feb 2021 23:41:00 +0000
Message-ID: <108906.c786951668@nixpkgs.nixlore.dev>
In-Reply-To: <108906@nixpkgs.nixlore.dev>
References: <108906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108906#issuecomment-786951668
X-GitHub-Login: cript0nauta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In any case, this problem existed also before this pull request.

Before this change the database password was hardcoded to "miniflux", so there was no need for performing special quoting.

> Unfortunately, I don't know the recommend nixpkgs way of quoting. Perhaps others can weigh in on this question?

I'm not sure how would we url-encode the characters of a string using just Nix. An alternative that comes to my mind is to add an assertion checking that the password matches a regular expression (such as `[a-zA-Z0-9%]). If the assertion fails, building the configuration should abort and indicate the user to URL-encode the password to prevent problems.
