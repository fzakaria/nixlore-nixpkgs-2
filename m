From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_6_3: build with rust support
Date: Sat, 27 May 2023 08:22:06 +0000
Message-ID: <234311.c1565267359@nixpkgs.nixlore.dev>
In-Reply-To: <234311@nixpkgs.nixlore.dev>
References: <234311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234311#issuecomment-1565267359
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How is the error behavior in case the Linux build system doesn't like the provided Rust toolchain? Does it error out or does it silently drop the Rust options?

the `configfile` derivation will fail to build if there are "unused options" and `ignoreConfigErrors` is `false`.

However we should be careful to make sure the environment during the actual build is similar enough to the configfile, I'm not sure what would happen if the rust environment is correctly set up during the configfile run but not during the actual build.
