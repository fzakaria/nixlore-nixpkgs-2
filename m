From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: restic: calling /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-go-1.15.1 and panics
Date: Sat, 12 Sep 2020 06:15:15 +0000
Message-ID: <97810.c691422657@nixpkgs.nixlore.dev>
In-Reply-To: <97810@nixpkgs.nixlore.dev>
References: <97810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97810#issuecomment-691422657
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pretty sure this is because the Go infrastructure removes all references to the Go compiler (by replacing the store path with an impossible path) so the program doesn't depend on the compiler itself after it has been compiled... Though I could be totally wrong.

cc @zowoq who seems to be involved in our Go infra.
