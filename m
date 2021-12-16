From: "ylecornec" <ylecornec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Consistent PATH between ctx.actions.run and ctx.actions.run_shell
Date: Thu, 16 Dec 2021 10:28:17 +0000
Message-ID: <146389.c995640743@nixpkgs.nixlore.dev>
In-Reply-To: <146389@nixpkgs.nixlore.dev>
References: <146389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146389#issuecomment-995640743
X-GitHub-Login: ylecornec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for your help, indeed I do not have access to a darwin machine.

The tests seem to pass now (apart from the `aarch64-darwin` one).
It seems that the `customBash` wrapper was also used for commands from repository_rules, which are executed in the same environment as Bazel itself.


Without it, the python test failed because it was now missing the `which` binary in its environment, so I added it.

I also added the rest of the default tools to the `buildInput` of the bazel package itself, so that repository rules will have access to them.
