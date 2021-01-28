From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bundlerEnv/bundlerApp binstubs fail when invoked from a binstub with a different Gemfile
Date: Thu, 28 Jan 2021 23:04:15 +0000
Message-ID: <110974.c769457097@nixpkgs.nixlore.dev>
In-Reply-To: <110974@nixpkgs.nixlore.dev>
References: <110974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110974#issuecomment-769457097
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this doesn't just require nested binstubs; a coworker just failed on invoking a single `bundlerApp` binary and right now it's looking like it's because he has `GEM_ROOT` / `GEM_HOME` / `GEM_PATH` set in his environment (I'm assuming this comes from `rvm`). Like with `RUBYOPT` I don't know if this is something we can clean from within a ruby script.
