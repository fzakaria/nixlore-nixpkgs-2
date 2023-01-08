From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.nocturne: init at unstable-2022-10-15
Date: Sun, 08 Jan 2023 23:23:41 +0000
Message-ID: <208847.c1374957894@nixpkgs.nixlore.dev>
In-Reply-To: <208847@nixpkgs.nixlore.dev>
References: <208847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208847#issuecomment-1374957894
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, forgot to publish this review earlier. Fixed now.

I guess it’s fine, but we should file a bug upstream.

On Sunday, 8 January 2023, Samuel Ainsworth ***@***.***>
wrote:

> ***@***.**** commented on this pull request.
> ------------------------------
>
> In pkgs/development/python-modules/nocturne/dependencies.patch
> <https://github.com/NixOS/nixpkgs/pull/208847#discussion_r1064196053>:
>
> > +-  GIT_REPOSITORY https://github.com/google/googletest.git
> +-  GIT_TAG main
> ++  SOURCE_DIR @gtest_src@
> + )
> +
> + set(gtest_force_shared_crt ON CACHE BOOL "" FORCE)
> +diff --git a/setup.py b/setup.py
> +index 4863ae6..b5d3545 100644
> +--- a/setup.py
> ++++ b/setup.py
> +@@ -92,6 +92,8 @@ def main():
> +     # with open("./requirements.txt", "r") as f:
> +     #     requires = f.read().splitlines()
> +     setup(
> ++        # Adding `packages=` is necessary to get `python setup.py install` to work
> ++        packages=["nocturne", "cfgs"],
>
> I didn't check locally since nixpkgs-review is broken
>
> How is it broken? I thought this was fixed after ecf05f1
> <https://github.com/NixOS/nixpkgs/commit/ecf05f1c15eb348bf3f72cb2bc2729f6f10974ec>
>
> does this cause a top-level importable cfgs package to be created?
>
> Unfortunately, yes. But that's how nocturne is currently designed for
> better or worse. Even import nocturne doesn't work without having the
> top-level cfgs module present.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/208847#discussion_r1064196053>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AABICNHP7CF3IKIOMJUHD3LWRMNXHANCNFSM6AAAAAATPLCIQM>
> .
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
>
