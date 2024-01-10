From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.prefect: init at 2.14.13
Date: Wed, 10 Jan 2024 22:01:37 +0000
Message-ID: <260496.c1885808304@nixpkgs.nixlore.dev>
In-Reply-To: <260496@nixpkgs.nixlore.dev>
References: <260496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260496#issuecomment-1885808304
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is stanzas like [this](https://github.com/PrefectHQ/prefect/blob/0b04f70117df657ba2bd40680bc84fc9a0054d46/src/prefect/cli/server.py#L124). The `get_sys_executable()` returns the Python used, which I believe the build process sets as a simple `python3`, which does not have any of the dependencies, so the `uvicorn` module can't be found and the server start fails. If you run it in a shell, then the dependencies are in the environment and it works.

Maybe we can just wrap `bin/prefect` with a Python that has the dependencies if that all makes sense? Or this is just a bug in Nixpkgs?
