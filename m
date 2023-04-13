From: "crawford" <crawford@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsclient cannot open display
Date: Thu, 13 Apr 2023 19:55:58 +0000
Message-ID: <224512.c1507533351@nixpkgs.nixlore.dev>
In-Reply-To: <224512@nixpkgs.nixlore.dev>
References: <224512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224512#issuecomment-1507533351
X-GitHub-Login: crawford
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, ordering `emacs.service` after `graphical-session.target` seems to have worked. Thanks for the tip. I'm trying to work up a nice way to incorporate that into the service definition. Unfortunately, simply adding the "after" directive doesn't seem to be enough. I'm guessing that's because `default.target` is reached, or at least initiated, before `graphical-session.target`. I'm going to keep poking at it over the coming days.
