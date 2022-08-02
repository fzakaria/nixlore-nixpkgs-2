From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: woodpecker-cli: fails to find certs
Date: Tue, 02 Aug 2022 21:33:52 +0000
Message-ID: <184875.c1203235801@nixpkgs.nixlore.dev>
In-Reply-To: <184875@nixpkgs.nixlore.dev>
References: <184875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184875#issuecomment-1203235801
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, lmfao: https://github.com/woodpecker-ci/woodpecker/commit/1fb800329488de74c9db7cfc5dc43fb5a4efbad8

They were throwing an error no matter what, even if the process didn't fail (that's why you see `nil` in the logs).

You can apply that patch as a stopgap, to maintain compatibility with the server version (since I have no clue if the currently packaged server would be compatible with the newest CLI, we're a few months out of date). Alternatively, you can PR an upgrade for the entire Woodpecker suite.
