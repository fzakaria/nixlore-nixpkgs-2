From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lib and pkgs.lib loose sync when trying to overlay lib
Date: Mon, 24 Jan 2022 22:04:14 +0000
Message-ID: <156312.c1020593136@nixpkgs.nixlore.dev>
In-Reply-To: <156312@nixpkgs.nixlore.dev>
References: <156312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156312#issuecomment-1020593136
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was thinking about that earlier. It seems like a complete solution would look like introducing a concept of an "ambient" `lib` that's passed around the files in `pkgs` instead of importing `../lib`. Or maybe just adding a simple `{ inherit lib; }` overlay in specific places (although this wouldn't solve the `checkMeta` situation).
