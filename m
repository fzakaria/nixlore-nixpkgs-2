From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Tree-sitter: rewrite update script partially in python
Date: Sat, 10 Sep 2022 16:26:29 +0000
Message-ID: <190083.c1242763050@nixpkgs.nixlore.dev>
In-Reply-To: <190083@nixpkgs.nixlore.dev>
References: <190083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190083#issuecomment-1242763050
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was hoping to merge the partially-migrated version asap, since I think it already adds value (people can use the python code if any changes need to be made).
I will migrate the rest as far as possible in the future, but I can’t promise it will be soon.

The final version will always involve passing executables via the environment, because the alternative is writing the script as faux-python with `@interpolations@`, which I think is a non-solution.

The only thing that will probably go away is the remaining bash code in `checkTreeSitterRepos`, `update-all-grammars` and `atomically-write`.
