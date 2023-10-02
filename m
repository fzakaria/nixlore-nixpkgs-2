From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cc-wrapper mktemp invokation incompatible with MacOS
Date: Mon, 02 Oct 2023 20:17:37 +0000
Message-ID: <258607.c1743695216@nixpkgs.nixlore.dev>
In-Reply-To: <258607@nixpkgs.nixlore.dev>
References: <258607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258607#issuecomment-1743695216
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the wrapper picks up the `mktemp` binary from the system instead of the one from the store because the environment is not pure? This makes the behavior of this and other wrappers unpredictable. Maybe it would be better to make sure that the tools used in the wrapper are actually from its real runtime dependencies in the store?
