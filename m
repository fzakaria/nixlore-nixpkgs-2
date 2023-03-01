From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthingtray: 1.3.1 -> 1.3.2
Date: Wed, 01 Mar 2023 22:43:49 +0000
Message-ID: <209062.c1450965614@nixpkgs.nixlore.dev>
In-Reply-To: <209062@nixpkgs.nixlore.dev>
References: <209062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209062#issuecomment-1450965614
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this honestly sounds like something that shouldn't be done in the package but in a module. that module could be as simple as making sure the autostart file is correct and regenerating it if not. perhaps syncthingtray could come with an option to just generate the file and exit immediately to facilitate this?

Thanks for joining the discussion! It's fairly easy to generate the `.desktop` file ourselves, so no need to bother with such an upstream patch. If I get you right, you are thinking about a module that would run a script to check the contents of the current `.desktop` file? Maybe we can inject this behavior into syncthingtray itself - check if the `Exec=` path is correct on startup. I wonder whether I should share such a non trivial patch with upstream though..
