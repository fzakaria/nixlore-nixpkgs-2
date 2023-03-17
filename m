From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki: 2.1.15 -> 2.1.60
Date: Fri, 17 Mar 2023 01:33:21 +0000
Message-ID: <221229.c1472981512@nixpkgs.nixlore.dev>
In-Reply-To: <221229@nixpkgs.nixlore.dev>
References: <221229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221229#issuecomment-1472981512
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for running that @GabrielDougherty

Indeed this PR breaks ankisyncd.
I think we may want to drop that package entirely instead of fixing it.
Due to it depending on an old anki version ([2.1.49](https://github.com/ankicommunity/anki-sync-server/blob/f2c4316e29e5fefe9e80f233ea282cf548b9aad4/pyproject.toml#L12)), fixing it would require pulling in a second anki version.

Per this issue https://github.com/ankicommunity/anki-sync-server/issues/158, it won't work with this anki anyway.
Running:
```
SYNC_USER1="testuser:testpassword" ./result/bin/anki --syncserver
```
for this PR also runs a syncserver fine (or at least doesn't error out! I didn't verify anything more complicated).

Any objection to dropping `ankisyncd` with the recommendation to switch to the built-in `anki` one?
