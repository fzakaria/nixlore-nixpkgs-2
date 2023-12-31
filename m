From: "RatCornu" <RatCornu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tachidesk-server: init at 0.7.0
Date: Sun, 31 Dec 2023 11:38:27 +0000
Message-ID: <257733.c1872927565@nixpkgs.nixlore.dev>
In-Reply-To: <257733@nixpkgs.nixlore.dev>
References: <257733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257733#issuecomment-1872927565
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed the small issues I found after testing, and I didn't manage to make the package run with the non-headless `jdk17`. I got a SIGSEGV because of GTK. As the program is intended to run in the browser and can run without issue with the `jdk17_headless`, I think it is not a big issue if `initialOpenInBrowserEnabled` is always set to `false`.

Moreover, I added an option `enableSystemTray` which is recommended by the wiki for headless servers.
