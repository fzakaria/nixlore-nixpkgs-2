From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] formats.ini: Introduce `listToValue` argument
Date: Mon, 03 May 2021 22:00:47 +0000
Message-ID: <121613.c831562448@nixpkgs.nixlore.dev>
In-Reply-To: <121613@nixpkgs.nixlore.dev>
References: <121613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121613#issuecomment-831562448
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since it's not obvious what the semantics of empty lists should be, I'd rather we disallow them by using `types.nonEmptyListOf`. That might break existing configurations using `listsAsDuplicateKeys` though.
If we allow them, I actually prefer the former behaviour, i.e. an empty list corresponding to an empty string.
