From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drone: 2.12.1 -> 2.13.0
Date: Thu, 22 Sep 2022 03:37:14 +0000
Message-ID: <192251.c1254479208@nixpkgs.nixlore.dev>
In-Reply-To: <192251@nixpkgs.nixlore.dev>
References: <192251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192251#issuecomment-1254479208
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @superherointj I'm not sure what you mean, the phases aren't overloaded in this package. I suspect I am misunderstanding something though.

Hi techknowlogick,

Sorry for not communicating clear enough.

Phases are executed in order, such as: Unpack => Patch => Configure => Build => Check => Install
To refactor following phases, attributes order would be:
* `src`(unpack)
* `vendorSha256` (add after `src`)
* `tags` (configure)
* `checkInputs` (check)
