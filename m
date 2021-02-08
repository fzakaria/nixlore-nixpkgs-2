From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: *FlagsArray do not work as people expect them to
Date: Mon, 08 Feb 2021 14:13:10 +0000
Message-ID: <112054.c775177950@nixpkgs.nixlore.dev>
In-Reply-To: <112054@nixpkgs.nixlore.dev>
References: <112054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112054#issuecomment-775177950
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Isn't it just a case to find implicit List's `toString` and replace it with `lib.escapeShellArgs` ?
> `toString` works like `lib.concatStringsSep " "` but often used in places where `lib.escapeShellArgs` should be

Adding explicit escaping will not work, Nix passes everything to Bash as a literal string so all the backslashes and quotes would just become literal parts of the first array item, AFAICT. See https://github.com/NixOS/nixpkgs/pull/112104#discussion_r571627614
