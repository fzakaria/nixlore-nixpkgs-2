From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Sat, 13 Feb 2021 02:00:41 +0000
Message-ID: <112477.c778544420@nixpkgs.nixlore.dev>
In-Reply-To: <112477@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#issuecomment-778544420
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@minijackson I like your idea of using runtime variables.
What about letting the user define their runtime.exs file, and then just patching the env.sh.exs file in the end.
Since env.sh.exs is actually just a shell file, it would just be a matter of concatenating `export VAR="my_value"` at the end of it.

I personally only use runtime env vars for secret stuff, however I'm concerned about the experience for people starting a new phoenix project. I don't know why, but the phoenix default is to have DATABASE_URL as a compile time dependency. I was thinking to add `compileEnvVars` and just inject that in the preConfigure hook if people need.

Then we could define `runtimeEnvVars` inside a service definition (in a later PR perhaps?) and those would just patch the env.sh file inside the release.
That way we stay completely out of defining runtime env vars when we are just building the service.

PS: Here is the explanation around RELEASE_TMP and mix release.init.
- mix release.init
When you mean mix release.init done by upstream, we mean the end user right? The reason I mentioned asking the user to do it, is that it's not mandatory, some people never do it. Maybe we can add a check for those files on build to make sure they are there. The reason it can be useful is that it provides a file env.sh.exs that is just a shell file to pass on extra runtime environment variables. In the [official elixir doc](https://hexdocs.pm/mix/Mix.Tasks.Release.html#module-runtime-configuration), they use the runtime.exs by just calling System.fetch_env!/1 . It looks like the job of supplying environment variable is instead carried out by env.sh

- RELEASE_TMP
Upon starting a release, some space on the disk will be used to write some configuration variables in a file. It does so in the RELEASE_TMP specified directory. Usually it's just the same directory as the release, but if we build the release in the nix store, that location won't be writable. So we need to supply a writable location that will be used to store the BEAM config variables. If you don't set this variable and try to run your release, it should throw an error regarding a not writable path. I'm not sure why you didn't get an error.

PPS: out of curiosity, did you use the yarn2nix tool? I'm wondering how well it works, if it works well, I was thinking we could add some documentation about it too.
