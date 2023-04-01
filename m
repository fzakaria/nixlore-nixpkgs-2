From: "GrabbenD" <GrabbenD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow '-p' option to be customized in fetchpatch
Date: Sat, 01 Apr 2023 22:01:15 +0000
Message-ID: <224259.c1493137129@nixpkgs.nixlore.dev>
In-Reply-To: <224259@nixpkgs.nixlore.dev>
References: <224259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224259#issuecomment-1493137129
X-GitHub-Login: GrabbenD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> stripLen acts as the -p parameter when applying a patch.
> https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchpatch/default.nix#L5

It sounds like that's the intended approach but `stripLen = 2;` doesn't work with this patch @pennae. Perhaps I'm doing something wrong?

---

My current workaround is to to keep a local version of the original patch with updated paths for now:
> `orig/virglrenderer-0.10.4/` -> `virglrenderer-0.10.4-orig/`
> `src/virglrenderer-0.10.4/` -> `virglrenderer-0.10.4/`
