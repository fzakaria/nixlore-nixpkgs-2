From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pure-maps: init at 2.6.0
Date: Sat, 13 Mar 2021 15:10:18 +0000
Message-ID: <107836.c798489185@nixpkgs.nixlore.dev>
In-Reply-To: <107836@nixpkgs.nixlore.dev>
References: <107836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107836#issuecomment-798489185
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reporting! Looks like it works in `nix-shell`, but not when installed on the system. Think the problem is that propagatedBuildInputs works for python dependencies if you're doing python development in a shell, but they need to be added to the wrapper for an application like pure-maps. I've created a new PR which should fix the issue: #116209.
