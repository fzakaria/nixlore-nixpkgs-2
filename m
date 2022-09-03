From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sile: Drop broken flag on Darwin
Date: Sat, 03 Sep 2022 18:55:06 +0000
Message-ID: <189582.c1236181883@nixpkgs.nixlore.dev>
In-Reply-To: <189582@nixpkgs.nixlore.dev>
References: <189582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189582#issuecomment-1236181883
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the output @Mic92, that's quite helpful since I don't have access to anything Darwin to actually test. However without access it's hard to find a fix!

Notably this error is from the `make selfcheck` step that runs after it thinks it has already built everything successfully. So no errors from the build, it just turns out the shared library it built is not usable.

The error is not that it couldn't *find* the `justenoughlibtexpdfo.so` module, but for some reason it can't load. It might be looking for something called `lib/libtexpdf.0.dylib`, but that isn't a build artifact I'm familiar with. Platform specific output from autotools? Maybe. But also broken.

Looking around the web the most similar error I can find (e.g. [this SO question](https://stackoverflow.com/questions/36530699/error-importing-packages-into-torch) are about *torch* in Luajit. Some people used to have similar issues on Mac OSX with that project. Unfortunately their solution seems to be scrubbing Python/Anaconda related stuff from their paths before trying to build. That doesn't sound so promising for us.
