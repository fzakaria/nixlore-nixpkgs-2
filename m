From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell -p: unsafeDiscardStringContext missing error
Date: Mon, 19 Apr 2021 18:00:38 +0000
Message-ID: <119739.c822664213@nixpkgs.nixlore.dev>
In-Reply-To: <119739@nixpkgs.nixlore.dev>
References: <119739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119739#issuecomment-822664213
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Usually this happens when the running `nix-daemon` and the `nix-shell` you are running go out of sync in a significant way. This is often triggered by a `nix-env -u` which hits the mentioned issue. A rollback of your environment *should* resolve this issue.

What does `readlink $(type -p nix-shell)` print? Have you tried restarting your `nix-daemon`?
