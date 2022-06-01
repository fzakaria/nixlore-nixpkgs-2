From: "alex-ameen" <alex-ameen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Revert "Add mingwW64-llvm cross-system.""
Date: Wed, 01 Jun 2022 02:33:42 +0000
Message-ID: <173498.c1143053800@nixpkgs.nixlore.dev>
In-Reply-To: <173498@nixpkgs.nixlore.dev>
References: <173498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173498#issuecomment-1143053800
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is likely the safest move.

I do think that these patches are useful to add as a setup hook or
alternate build for libtool that can be applied on a per-project basis.

The email thread has more details but the largest issue I saw was that
really this is a patch that fundamentally alters parts of libtool,
conflicting with the existing UI, for all platforms and tools in order to
resolve an issue in a specific Windows build env that is able to use two
compilers and two link editors.

If you fall into this specific category of user, and you understand the way
that the UI has been altered, then I think it's a very useful set of
patches; but as written they do not limit the scope of changes to the
relevant environment, they are not optionally enabled, and they do not
update the relevant documentation about the UI differences.

On Tue, May 31, 2022, 1:31 PM sternenseemann ***@***.***>
wrote:

> Well, we definitely can't apply libtool patches that have been rejected
> upstream and cause incorrect behavior in some cases. If they are indeed
> required for mingw64-llvm cross, we should make them conditional to that
> platform. Unfortunately this means someone needs to keep an eye on
> cross-trunk whenever libtool is updated.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/173498#issuecomment-1142511799>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AA3ORYTGOFUFP2F2S6PQJQTVMZLJDANCNFSM5WIUDRZQ>
> .
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
>
