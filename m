From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babashka: make rlwrap optional in wrapper
Date: Thu, 10 Aug 2023 10:00:52 +0000
Message-ID: <248207.c1672925828@nixpkgs.nixlore.dev>
In-Reply-To: <248207@nixpkgs.nixlore.dev>
References: <248207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248207#issuecomment-1672925828
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You know the difference but how would you use both in the same shell? You still need one defined as alias under different name.

I could just use `nix-shell -p babashka-unwrapped` to have `bb` aliased to non wrapped version for that session. This is how nix works in general, not just for this particular change.

> Also as a script author, when you distribute scripts like bb tasks | bb -io '(->> *input* (drop 2) (map #(-> % (str/split #" ") first)))' to people, you want to explain people to use bb without rlwrap every-time?

I don't think most people would classify this as a script, more like interactive usage instead. Script are generally put in a file and I can use the same trick I showed before to have the version of babashka I want inside that context.
