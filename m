From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] `lib.fileset.trace`, `lib.fileset.traceVal`: init
Date: Tue, 03 Oct 2023 15:58:03 +0000
Message-ID: <256417.rc1344348103@nixpkgs.nixlore.dev>
In-Reply-To: <256417.rc1344334598@nixpkgs.nixlore.dev>
References: <256417@nixpkgs.nixlore.dev> <256417.rc1344334598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256417#discussion_r1344348103
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/tests.sh b/lib/fileset/tests.sh
> @@ -101,16 +118,113 @@ expectFailure() {
> [...]
> +
> +            # Start inotifywait in the background to monitor all excluded paths
> +            coproc watcher {
> +                # inotifywait outputs a string on stderr when ready
> +                # Redirect it to stdout so we can access it from the coproc's stdout fd
> +                # exec so that the coprocess is inotify itself, making the kill below work correctly
> +                # See below why we listen to both open and delete_self events
> +                exec inotifywait --format='%e %w' --event open,delete_self --monitor "$@" 2>&1

As long as it passes in CI I think it's okay, this does allow some nice tests that would be impossible otherwise. (Btw this already existed before this PR, I just refactored the code here)
