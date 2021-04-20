From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] julia: cleanup/reorganisation
Date: Tue, 20 Apr 2021 10:39:14 +0000
Message-ID: <117881.c823171320@nixpkgs.nixlore.dev>
In-Reply-To: <117881@nixpkgs.nixlore.dev>
References: <117881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117881#issuecomment-823171320
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon 19 Apr 2021, Samuel Ainsworth wrote:
> 
> I just tried building on macOS (with https://github.com/NixOS/nixpkgs/pull/119923 cherrypicked in), and got the following error: https://gist.github.com/samuela/6074168cbb7194c59d0f396473af99a5.

Wait, what? That is not good. Not good at all! It appears to try to fetch libosxunwind, which I assumed would come with the source but apparently it does not:

    haneda> tar tfv julia-1.6.0-full.tar.gz | grep unwind
    -rw-r--r-- buildworker/buildworker      0 2021-03-24 20:02 julia-1.6.0/deps/checksums/osxunwind
    -rw-r--r-- buildworker/buildworker   3455 2021-03-24 20:02 julia-1.6.0/deps/checksums/unwind
    -rw-r--r-- buildworker/buildworker  15831 2021-03-11 20:09 julia-1.6.0/deps/patches/libunwind-cfa-rsp.patch
    -rw-r--r-- buildworker/buildworker   5334 2020-12-01 05:11 julia-1.6.0/deps/patches/libunwind-prefer-extbl.patch
    -rw-r--r-- buildworker/buildworker    404 2020-12-01 05:11 julia-1.6.0/deps/patches/libunwind-static-arm.patch
    -rw-r--r-- buildworker/buildworker   5361 2021-03-24 20:02 julia-1.6.0/deps/unwind.mk
    -rw-r--r-- buildworker/buildworker   854114 2021-03-24 20:20 julia-1.6.0/deps/srccache/libunwind-1.3.2.tar.gz

Even if you do add `curl`, it will fail in the sandbox as networking is disabled. What is necessary is something along the lines of how the “old” `1.0.nix` script worked, which fetched each tarball at the top of the expression – but only do this for libosxunwind and only on macOS of course. I could have this done in a matter of minutes, but not being able to debug on macOS is a pain.

> I don't want macOS build failures to prevent this from going through however. I think best to merge the simplest thing that builds and passes the test suite on linux, and then macOS builds can always be fixed later.

Not sure what the greater Nixpkgs community would feel about this. Although my intuition says that both the v1.0.x and v1.5.x expressions are most likely broken and not passing their test suite and only got through due to tests being disable, that does not really automatically mean that we can push something through that we know for a fact will break macOS and aarch64. A can of worms has been opened, so there may still be some time before we see a merge – sadly.
