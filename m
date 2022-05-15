From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsWrapper: Put autoloads behind optional flag
Date: Sun, 15 May 2022 10:11:19 +0000
Message-ID: <171393.c1126901329@nixpkgs.nixlore.dev>
In-Reply-To: <171393@nixpkgs.nixlore.dev>
References: <171393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171393#issuecomment-1126901329
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The added autoload code for this wrapper has helped me to reduce my configs a good bit because I can now use functions without having to know what package they are coming from and `require`ing them. This is also very helpful if you want to call emacs functions from the CLI. But this code can cause problems when there is a badly misbehaving package like what arose here https://github.com/NixOS/nixpkgs/pull/168954#issuecomment-1114806352 , even though I made sure to call the `#'load` function with the `NO-ERROR` argument.

> I think we should either disable the functionality outright or fix it.

I am fine with both. I think that others can also benefit from this autoloading but, since I cannot reproduce the error, I can not work on any fix. In which way should we proceed?
