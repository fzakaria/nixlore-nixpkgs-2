From: "erosennin" <erosennin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prosody: fix broken tests
Date: Thu, 11 Feb 2021 20:28:30 +0000
Message-ID: <112801.c777768370@nixpkgs.nixlore.dev>
In-Reply-To: <112801@nixpkgs.nixlore.dev>
References: <112801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112801#issuecomment-777768370
X-GitHub-Login: erosennin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it seems like we now want to use the `join_muc_wait`

That was my first thought, but `join_muc_wait()` is not in the [released version](https://lab.louiz.org/poezio/slixmpp/-/blob/slix-1.7.0/slixmpp/plugins/xep_0045/muc.py) yet. Seems like there is no easy way to wait for actually joining the chat with silxmpp 1.7.0. Perhaps we should return to it later after 1.8.0 is released.

> The CthonTest class is run asynchronously. I did not find a way to exit with the appropriate exitcode, hence the grep.

Hmmm, you are right. I removed the grep mainly because it hid all logging messages and tracebacks and made the test so hard to debug. Added a workaround instead. Also made sure that the script does not hang indefinitely if an error happens.
