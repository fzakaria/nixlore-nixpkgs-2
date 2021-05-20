From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python tests executed on source instead of artifacts
Date: Thu, 20 May 2021 04:24:41 +0000
Message-ID: <123561.c844675801@nixpkgs.nixlore.dev>
In-Reply-To: <123561@nixpkgs.nixlore.dev>
References: <123561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123561#issuecomment-844675801
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why `preCheck = "pushd $out/${python.sitePackages}"` doesn't work for us?

The problem with this is that it makes using testing tools like pytest/nose more complicated. Since the ./tests directory is not anymore in the current directory, you'd need to tell pytest the path to the `./tests` dir via flag. The default behavior of pytest then is to switch back to the original directory and execute the tests from there. So you're back to the original problem. You would also need to set `--rootdir`.
If we go this way we will rely on the users all knowing about this and calling the tests the right way. We could include that into the test hooks, but they are not always used.

EDIT: I just tried and even with `"--rootdir $out/${python.sitePackages}"` it still doesn't work. Not sure what is the exact reason.
