From: "TethysSvensson" <TethysSvensson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: signal-desktop cannot open links in the browser
Date: Tue, 06 Jul 2021 09:03:22 +0000
Message-ID: <124901.c874590309@nixpkgs.nixlore.dev>
In-Reply-To: <124901@nixpkgs.nixlore.dev>
References: <124901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124901#issuecomment-874590309
X-GitHub-Login: TethysSvensson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried to debug this issue using strace. On my machine, this seems to be caused by #122926, as `xdg-open` will fail to execute because the `LD_PRELOAD` will be propagated to the call to open the browser.
