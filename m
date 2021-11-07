From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kwin: bypass environment variables from ld.so
Date: Sun, 07 Nov 2021 12:28:33 +0000
Message-ID: <143842.c962602063@nixpkgs.nixlore.dev>
In-Reply-To: <143842@nixpkgs.nixlore.dev>
References: <143842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143842#issuecomment-962602063
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you elaborate? I'm not familiar with their code and doesn't find related code.

Sorry, my memory was not accurate. It's `kinit` that does something similar. `start_kdeinit` is a setuid program that reads its environment over stdin from its caller. I remembered it because we have a [patch](https://github.com/NixOS/nixpkgs/blob/94d91a448b87a70204485bd768977c07575911e8/pkgs/development/libraries/kde-frameworks/kinit/0004-start_kdeinit-environ-hard-limit.patch) that increases the limit on the environment size, which is too small for all the wrappers we use. I'm not even sure if this is as safe as the situation here, because `start_kdeinit` _is_ privileged.

Anyway, suffice to say, I think your solution is appropriate.
