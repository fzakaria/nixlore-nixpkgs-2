From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows: add build action
Date: Tue, 04 Aug 2020 13:19:30 +0000
Message-ID: <94658.c668592266@nixpkgs.nixlore.dev>
In-Reply-To: <94658@nixpkgs.nixlore.dev>
References: <94658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94658#issuecomment-668592266
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the goal? Isn't ofborg sufficient? I'd hate to add yet another CI system that can break.

It's to migrate responsibilities from ofborg. Ofborg can be only maintained right now by a 1-2 people, because there is not testing setup that allows to reproduce the environment. The idea is to combined this with a binary cache so that builds can be re-used between runs (important for staging) and also that reviewers can download them without re-compiling. ofborg also does not build macOS for all users since builds run without sandbox. Users needs to be explicitly trusted/whitelisted. Github actions solve this problem.
