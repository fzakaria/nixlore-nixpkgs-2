From: "hyphenrf" <hyphenrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unityhub: 2.3.2 -> 3.4.1
Date: Thu, 09 Feb 2023 14:48:38 +0000
Message-ID: <204005.c1424308394@nixpkgs.nixlore.dev>
In-Reply-To: <204005@nixpkgs.nixlore.dev>
References: <204005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204005#issuecomment-1424308394
X-GitHub-Login: hyphenrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, similar experience here.. The signup process is basically:
- open the hub
- click sign in, it opens the default browser window (likely with xdg-open)
- sign in on the browser, it redirects to a `unityhub://login?...` URL <-- firefox by default (?) prevents this from going through
- if x-scheme-handler is set up correctly, and the browser allows redirection, the hub picks up the URL <-- possible failure point
- once the token is picked up from the URL, finalize the sign-in process in the hub <-- fails here because of firewall (?)

I'm not sure how much of this process are we supposed to streamline from our side.
