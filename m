From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 20.09 getting warnings from mandb
Date: Thu, 15 Oct 2020 13:34:51 +0000
Message-ID: <100288.c709328701@nixpkgs.nixlore.dev>
In-Reply-To: <100288@nixpkgs.nixlore.dev>
References: <100288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100288#issuecomment-709328701
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I wrote `documentation.man.generateCaches`. This option is off by default (it's quite expensive to build the cache) unless you have `programs.fish.enable = true`. The reason is a man-db cache is needed for proper completion of the `man` command in fish. If you see the cache being generated but you don't have fish or `generateCaches` then this is a bug.

About the errors, I'm not sure what's the meaning, probably an issue with the format of those man pages. In any case you shouldn't worry about them: if the command fails the page simply won't be included in the cache and nothing more.
