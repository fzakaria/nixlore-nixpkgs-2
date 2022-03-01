From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Disallow declaring options named `config` and `options` (and others)
Date: Tue, 01 Mar 2022 23:30:41 +0000
Message-ID: <162398.c1055968266@nixpkgs.nixlore.dev>
In-Reply-To: <162398@nixpkgs.nixlore.dev>
References: <162398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162398#issuecomment-1055968266
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds good, disallowing defining options that could also be in the top-level makes sense since we're allowing to collapse the `config` prefix.

One way to fix that is to check those during evaluation and fail if they exist. Then add yet another top-level `allowTopLevelKeys = []` that as a whitelist on top of the previous check. That way it gives a path for users to upgrade. They can temporarily whitelist the keys until they rename them to something else. That logic would also apply to sub-modules. Does that make sense?

There are some other points presented, but they don't seem more adjacent than being a requirement to this core change (I would love to rename `options` to `schema`)
