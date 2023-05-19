From: "darkone23" <darkone23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: moonrepo
Date: Fri, 19 May 2023 07:13:14 +0000
Message-ID: <232712.c1554133221@nixpkgs.nixlore.dev>
In-Reply-To: <232712@nixpkgs.nixlore.dev>
References: <232712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232712#issuecomment-1554133221
X-GitHub-Login: darkone23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I see I missed that earlier context there.

I was working on a weird project flake locally and I ran into those test issues as well. 

Now I am wondering... perhaps somehow moon is incompatible with nixos because of those test failures?

I opened this issue on the project to help debug my test failures:
https://github.com/moonrepo/moon/issues/858

And I discovered those tests were failing because the system was verifying it could run the node binaries it brought around:

- https://github.com/moonrepo/moon/issues/858#issuecomment-1554117385

I wanted to work on a project that uses moon to manage its dependencies.

I think the moon tool as packaged would still work in non-nixos environments, but do those node failures mean that the way moon is trying to help manage frontend dependencies is broken on nixos?

I wonder... is there any way I could work on projects whose toolchain is managed by moon on nixos?

*update*: After some guidance in the nixos chat room I was pointed to https://github.com/Mic92/nix-ld
