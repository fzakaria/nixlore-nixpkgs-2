From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: service.uwsgi not creating runDir directory
Date: Mon, 25 Jan 2021 13:09:30 +0000
Message-ID: <110691.c766804654@nixpkgs.nixlore.dev>
In-Reply-To: <110691@nixpkgs.nixlore.dev>
References: <110691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110691#issuecomment-766804654
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, right! :+1: So, `RuntimeDirectory` couldn't be used if custom `runDir` wasn't under `/run/`. Maybe then use `RuntimeDirectory` if `runDir` is under `/run/` and otherwise tell the user to create the directory manually?

Or, alternatively, a backwards incompatible change could be that `runDir` is interpreted to mean the path under `/run`. So, `runDir = "uwsgi"` would mean `RuntimeDirectory=uwsgi` which means `/run/uwsgi` path. But, indeed, this is backwards incompatible as such. Unless, `runDir` is interpreted as `RuntimeDirectory` if it has no leading slash.. So, `runDir = "/foo/bar"` would mean `/foo/bar` but `runDir = "foo/bar"` would mean `/run/foo/bar`... Ok, I'm getting a bit carried away.. :smile: But I would find it sufficient if the users were forced to use `RuntimeDirectory` instead of abitrary path.
