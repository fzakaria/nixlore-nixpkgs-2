From: "smcv" <smcv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Tue, 26 Jan 2021 20:48:41 +0000
Message-ID: <100655.c767818329@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-767818329
X-GitHub-Login: smcv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As long as pressure-vessel bind-mounts `/nix` it should inherit that behaviour from the outer bwrap

Sorry, no, this is not the behaviour pressure-vessel wants. Processes inside the soldier container don't want to read `/etc/ld.so.cache` and see NixOS' libraries. They want to read whatever `ld.so.cache` filename is "naturally" loaded by glibc, and see *soldier's* libraries, read from the *container's* `/etc/ld.so.cache`.

Processes in the soldier container should be loading ~ 80% soldier libraries. The only libraries from NixOS they want to be loading are a carefully selected subset, mostly the graphics drivers, for which they currently use `LD_LIBRARY_PATH`.
