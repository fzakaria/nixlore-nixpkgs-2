From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot override systemd user units in NixOS
Date: Fri, 14 May 2021 20:18:05 +0000
Message-ID: <122870.c841479509@nixpkgs.nixlore.dev>
In-Reply-To: <122870@nixpkgs.nixlore.dev>
References: <122870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122870#issuecomment-841479509
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, systemd wants the units in `lib/systemd/user` but then have difficulties finding them again because it looks for units reachable from `$XDG_DATA_DIRS`. I don't know why its done in that way but the workaround I found was to make them available in both places. In any case, I'm very glad it worked out for you because it would have been a pain to figure out a solution otherwise 😀
