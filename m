From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: pull OOMPolicy patches for sessions
Date: Sat, 14 Jan 2023 20:13:19 +0000
Message-ID: <210687.c1382905515@nixpkgs.nixlore.dev>
In-Reply-To: <210687@nixpkgs.nixlore.dev>
References: <210687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210687#issuecomment-1382905515
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in your case it sounds to us like your analysis is correct. we use i3 instead of a more common desktop environment and haven't configured it to launch each application in a fresh scope, so they all end up being launche in the scope of the login session. if we *did* configure our i3 to use fresh scopes we'd still have the problem because we use a single instance of kitty to launch all our terminals (and kitty also doesn't do scopes), so we might not lose the entire login session but we *would* lose all terminals (which in our case amounts to pretty much the same thing). as far as we can tell this problem would also affect ssh login, which would see the entire login session killed if one used ControlMaster and a single command ran anywhere were oom-killed.
