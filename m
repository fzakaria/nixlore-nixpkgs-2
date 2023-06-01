From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nitter: Name or service not known
Date: Thu, 01 Jun 2023 17:53:38 +0000
Message-ID: <235359.c1572530032@nixpkgs.nixlore.dev>
In-Reply-To: <235359@nixpkgs.nixlore.dev>
References: <235359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235359#issuecomment-1572530032
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had the same issue in my instance and found the solution now after a few hours of debugging. The culprit is the `services.nitter.config.proxy` option introduced in d1d81f1866aa2449cbb2fabd229ac867a3f3e90b as nitter now tries to use `"null"` as proxy which fails due to how nim parses the URL.

You can work around this issue by explicitly setting `services.nitter.config.proxy = "";` or alternatively change the type to `types.str` and set `""` as the default.

I've created a PR (#235425) to fix this in the NixOS module.
