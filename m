From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: security.acme.certs fails to renew certs if email has changed.
Date: Mon, 19 Sep 2022 00:14:49 +0000
Message-ID: <190493.c1250419475@nixpkgs.nixlore.dev>
In-Reply-To: <190493@nixpkgs.nixlore.dev>
References: <190493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190493#issuecomment-1250419475
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My best guess is that registration failed for some reason, but the folders were created. If you changed email -> "run" happens but registration fails -> next run may detect a folder but it is empty.

I've created a [draft PR](https://github.com/NixOS/nixpkgs/pull/191861) and you can [see the fix](https://github.com/NixOS/nixpkgs/pull/191861/files#diff-f72bfee4e4288266759893ea9ae9b14380c9169157e61dae1a35132757b387e0R381) I've implemented here. This should be more than enough to catch your case.
