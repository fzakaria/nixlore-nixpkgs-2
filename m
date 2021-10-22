From: "dguenther" <dguenther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request: openvscode-server
Date: Fri, 22 Oct 2021 03:35:54 +0000
Message-ID: <140344.c949259147@nixpkgs.nixlore.dev>
In-Reply-To: <140344@nixpkgs.nixlore.dev>
References: <140344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140344#issuecomment-949259147
X-GitHub-Login: dguenther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Made some progress -- There are two separate versions of esbuild in the project, one in the root and one in extensions. `postinstall` runs a script that executes `yarn install` in a few other directories, which then triggers another `postinstall` that attempts to download esbuild.

I think you were on the right track with adding `--ignore-scripts` to that postinstall script, but it seemed a bit tricky to replace via substitution. We could probably patch it instead, but I ended up just reimplementing the postinstall script with `find` and building the necessary esbuild versions within the derivation.

It got further along in the build, but I think it's looking for the node sources now:
```
[05:07:58] 'node' errored after 20 s
[05:07:58] Error: getaddrinfo ENOTFOUND nodejs.org
    at GetAddrInfoReqWrap.onlookup [as oncomplete] (dns.js:69:26)
    at GetAddrInfoReqWrap.callbackTrampoline (internal/async_hooks.js:131:17)
error Command failed with exit code 1.

    at checkExecSyncError (child_process.js:760:11)
    at Object.execSync (child_process.js:833:15)
    at /build/source/build/gulpfile.server.js:274:7
    at /build/source/build/lib/task.js:45:28
    at new Promise (<anonymous>)
    at _doExecute (/build/source/build/lib/task.js:34:12)
    at _execute (/build/source/build/lib/task.js:25:11)
    at package-server-server-min (/build/source/build/lib/task.js:64:19)
    at async _execute (/build/source/build/lib/task.js:25:5)
    at async Promise.all (index 1)
    at async result (/build/source/build/lib/task.js:73:9)
    at async _execute (/build/source/build/lib/task.js:25:5)
    at async package-server-min (/build/source/build/lib/task.js:64:13)
    at async _execute (/build/source/build/lib/task.js:25:5)
    at async result (/build/source/build/lib/task.js:64:13)
    at async _execute (/build/source/build/lib/task.js:25:5)
error Command failed with exit code 1.
```
I'll have some more time this weekend to make progress on it, but here's my WIP branch: https://github.com/NixOS/nixpkgs/compare/master...dguenther:openvscode-server?expand=1
