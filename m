From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [ruby] bundlerEnv does not respect propagatedBuildInputs
Date: Fri, 27 Nov 2020 18:13:34 +0000
Message-ID: <105079.c734943046@nixpkgs.nixlore.dev>
In-Reply-To: <105079@nixpkgs.nixlore.dev>
References: <105079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105079#issuecomment-734943046
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I expect that when I install my gems then my PATH will contain the `d8` binary from the `v8` package.

propagatedBuildInputs will allow those inputs to be available on the next downstream dependency. It doesn't give any guarantee about the dependencies being available in the user env.

The package will need to be patched so that when it shells out to the command, it's referencing a store path instead of just a command name.

propagatedNativeBuildInputs may work... but not sure
