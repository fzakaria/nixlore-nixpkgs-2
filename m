From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bitwig Studio 4.0.1: can't open gtk file dialog
Date: Sat, 21 Aug 2021 22:26:28 +0000
Message-ID: <133554.c903183485@nixpkgs.nixlore.dev>
In-Reply-To: <133554@nixpkgs.nixlore.dev>
References: <133554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133554#issuecomment-903183485
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I played a little bit around with that problem. It seems to be connected to a change of `vfork` to `posix_spawn`.

further references: https://stackoverflow.com/questions/61301818/java-failed-to-exec-spawn-helper-error-since-moving-to-java-14-on-linux

As a quick workaround you can launch the application with: `bitwig-studio -Djdk.lang.Process.launchMechanism=vfork`

`bitwig-studio` is using an embedded version of java 16.
