From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthingtray: 1.3.1 -> 1.3.2
Date: Thu, 02 Mar 2023 00:33:44 +0000
Message-ID: <209062.c1451095365@nixpkgs.nixlore.dev>
In-Reply-To: <209062@nixpkgs.nixlore.dev>
References: <209062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209062#issuecomment-1451095365
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I get you right, you are thinking about a module that would run a script to check the contents of the current `.desktop` file? Maybe we can inject this behavior into syncthingtray itself - check if the `Exec=` path is correct on startup. I wonder whether I should share such a non trivial patch with upstream though..

yes, the module would check the file and rewrite it if necessary (or maybe even rewrite it unconditionally). this would have to happen before the desktop environment processes autostart files, otherwise we might start the wrong version of the program. crucially this also means that we can't put the check into syncthingtray: how would it not know that it *isn't* the "correct" version? only the module, nixos or home-manager, would really know that.

this check would have to run as a systemd user service, so it might even be possible to not use the autostart entry at all and set the dependencies of the unit just right. that's just an idea though and may well be too fragile, we don't use desktop environments so we don't know about their startup behavior.
