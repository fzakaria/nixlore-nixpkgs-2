From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: makeBinaryWrapper: Variable expansion at runtime
Date: Thu, 12 May 2022 00:13:00 +0000
Message-ID: <172583.c1124400233@nixpkgs.nixlore.dev>
In-Reply-To: <172583@nixpkgs.nixlore.dev>
References: <172583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172583#issuecomment-1124400233
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We would also want to catch usage of `$@, $*, $#, $?, $-, $$, $!, $0` at build time, and validation using wordexp itself would not help here - since these are allowed, but have unspecified behaviour.

Maybe writing a basic wordexp parser/validator in bash rather than C would not be too difficult, which could be used for build-time validation.
