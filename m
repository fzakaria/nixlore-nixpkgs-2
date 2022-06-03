From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpftrace: Pull tools into PATH
Date: Fri, 03 Jun 2022 23:35:09 +0000
Message-ID: <176158.rc889412836@nixpkgs.nixlore.dev>
In-Reply-To: <176158.rc889398507@nixpkgs.nixlore.dev>
References: <176158@nixpkgs.nixlore.dev> <176158.rc889398507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176158#discussion_r889412836
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bpftrace/default.nix b/pkgs/os-specific/linux/bpftrace/default.nix
> @@ -36,10 +36,25 @@ stdenv.mkDerivation rec {
> [...]
> +    (fetchpatch {
> +      url = "https://github.com/iovisor/bpftrace/commit/77e524e6d276216ed6a6e1984cf204418db07c78.patch";
> +      sha256 = "sha256-p0+GaJvZb0aHzd/Q+xRnwO3i43gTAs1IzDbea3ZuAAk=";
> +    })
> +
> +    # "tools: Allow skipping examples"
> +    (fetchpatch {
> +      url = "https://github.com/iovisor/bpftrace/pull/2256.patch";

> on the off chance the commit is refused upstream we'd need to revisite the solution here, it has had no feedback at all yet.
> 
> afaik we don't like to diverge from upstream, I personally think these commits don't fix anything urging so would normally say we can wait for 0.15.1 or 0.16 or whatever comes next, but I can agree the release cycle is slow enough so won't push back for merged changes.
> 
> Unmerged changes OTOH should wait, especially since we already have a corresponding rm in the install phase that does exactly the same thing, it's just a cleanup commit not fixing any real problem.

Right, I could leave the `fetchpatch`es out and just add this to `postInstall`:
```
ln -s $out/share/bpftrace/tools/*.bt $out/bin/
chmod +x $out/bin/*.bt
```

But I am under the impression that pulling patches is preferred and snippets like the above should always go with comments, which in this case meant links to the PRs/patches I submitted... so my reasoning was:  why not just fetch them directly (documents itself)?

I'm fine with it either way.
