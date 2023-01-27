From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libuv: fix musl libc dlerror test expectation
Date: Fri, 27 Jan 2023 22:21:41 +0000
Message-ID: <208275.r1273567138@nixpkgs.nixlore.dev>
In-Reply-To: <208275@nixpkgs.nixlore.dev>
References: <208275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208275#pullrequestreview-1273567138
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Just successfully built `libuv`, `pkgsMusl.libuv`, `pkgsStatic.libuv`.
Also tested some downstream dependencies, such as: `nodejs`, `mosquitto`, `cjdns`.
As it is staging, I haven't done a full downstream build.
So far, `linux-x86_64` looks good to me

Hydra is failing to build darwin. @toonn Would you mind having a look? [Also asked for help at Matrix Nix on macOS. Hope someone answers.] My fear is it breaks nodejs for darwin!

`nixpkgs-review` errors as: (unrelated)
* `error: Function called without required argument "python" at /nixpkgs/pkgs/servers/nosql/cassandra/generic.nix:4, did you mean "jython", "python2" or "python3"?`
  - Made a PR fixing it at: #213140
    - Update: PR is merged to master, but this PR is staging. So, `nixpkgs-review` is still failing.

Reviewed-by: superherointj <superherointj@users.noreply.github.com>
