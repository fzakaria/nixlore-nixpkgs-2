From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: *FlagsArray do not work as people expect them to
Date: Mon, 08 Feb 2021 11:31:28 +0000
Message-ID: <112054.c775079725@nixpkgs.nixlore.dev>
In-Reply-To: <112054@nixpkgs.nixlore.dev>
References: <112054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112054#issuecomment-775079725
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately, we cannot really do any better until we switch to [`__structuredAttrs`](https://github.com/NixOS/nixpkgs/pull/72074).

Isn't it just a case to find implicit List's `toString` and replace it with `lib.escapeShellArgs` ?
`toString` works like `lib.concatStringsSep " "` but often used in places where `lib.escapeShellArgs` should be
