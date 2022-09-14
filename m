From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir: remove "stray" reference from its BEAM artifacts
Date: Wed, 14 Sep 2022 18:49:54 +0000
Message-ID: <191200.c1247172009@nixpkgs.nixlore.dev>
In-Reply-To: <191200@nixpkgs.nixlore.dev>
References: <191200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191200#issuecomment-1247172009
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As far as I understand debug is stripped by default

Hmm I can't spot the code in `mixRelease` that would strip them

I'm not currently at a computer to test, though, else I'd just try adding a hook to strip them instead to see if it removes references like this does and confirm

Edit: It would be something like: `erl -noinput -eval 'lists:foreach(fun(F) -> beam_lib:strip(F) end, filelib:wildcard("'"$out"'/**/*.beam"))' -s init stop`
