From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: fix build times
Date: Mon, 06 Sep 2021 06:09:16 +0000
Message-ID: <136696.c913370446@nixpkgs.nixlore.dev>
In-Reply-To: <136696@nixpkgs.nixlore.dev>
References: <136696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136696#issuecomment-913370446
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If there were an error from `times`, a standalone assignment `var="$(times)"` would catch it and abort under `set -e`, while a more complicated statement using `$(times)` or `<(times)` will not. That’s probably okay here since `times` is specified to never fail, though it’s a good general principle to keep in mind.
