From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weka: use openjdk11
Date: Sun, 06 Nov 2022 00:02:57 +0000
Message-ID: <199747.c1304671438@nixpkgs.nixlore.dev>
In-Reply-To: <199747@nixpkgs.nixlore.dev>
References: <199747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199747#issuecomment-1304671438
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> They also promote an alternative JDK based on OpenJDK (Azul Zulu).

Yeah, I saw this too. We have Zulu packaged in nixpkgs too: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/zulu/default.nix. However I wouldn't recommend targeting it as default.

> But for some reason, OpenJDK 17 crashes at the startup and OpenJDK 11 is working nicely.

Both Zulu and OpenJDK need to pass the same test suite, and technically they should be 100% compatible with each other. So I am thinking the issue you're having is related with some flag that is missing on the wrapper or something else.

I would prefer we investigate this first instead of changing the default JDK to 11.
