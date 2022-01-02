From: "jdheyburn" <jdheyburn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] caddy: Omit `--adapter` from invocations if `null` supplied
Date: Sun, 02 Jan 2022 20:16:54 +0000
Message-ID: <153147.c1003769296@nixpkgs.nixlore.dev>
In-Reply-To: <153147@nixpkgs.nixlore.dev>
References: <153147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153147#issuecomment-1003769296
X-GitHub-Login: jdheyburn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, not sure I agree with you on that one. IMO it seems a bit surprising to specify a non-null value for adapter and not have it used at invocation time

Is a fair point. However when we think about what `--adapter caddyfile` is actually doing under the hood, is the default implied behaviour when it is omitted. I'm not married to it though,  I do agree that if the user specifies something then that's what they should get back. Ultimately I'm not a fan of adapter being defined by default if its not required to run.

> , and my read is that the behaviour isn't "use caddyfile when none is specified" but "use caddyfile when none is specified and the config filename starts with Caddyfile".

I know its existing logic but I'm not a fan of the dependence on filename starting with Caddyfile, but that's a trivial conversation for another time.
