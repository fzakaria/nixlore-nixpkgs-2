From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/contributing: enforce full commit hashes on github
Date: Sat, 03 Sep 2022 22:47:10 +0000
Message-ID: <189241.rc962209455@nixpkgs.nixlore.dev>
In-Reply-To: <189241.rc960864932@nixpkgs.nixlore.dev>
References: <189241@nixpkgs.nixlore.dev> <189241.rc960864932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189241#discussion_r962209455
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/coding-conventions.chapter.md b/doc/contributing/coding-conventions.chapter.md
> @@ -453,6 +453,8 @@ In the file `pkgs/top-level/all-packages.nix` you can find fetch helpers, these
>    }
>    ```
>  
> +When fetching from GitHub commits must always be referenced by their full commit hash. This is because GitHub shares commit hashes between all forks and returns a 404 if a short commit hash is ambigious. For some 6 character commits in nixpkgs this is already the case. It is a practical DoS attack to push great amounts of auto generated commits into forks and was already [demonstrated against GitHub Actions Beta](https://blog.teddykatz.com/2019/11/12/github-actions-dos.html).

> Assuming your readers know what 404 means without providing context is quite a bold move. If you don't define a technical term inline, please link to an authoritative definition.

Sure we can improve the wording a bit and add Not Found but linking the RFC which contains the technical implementation details is not helpful. In the context it does not matter what the server returns or what it technically means, the important part is that the server does not longer return the patch and an uncached build fails.

---

Also this discussion is a bit off topic for this change. Can we move this to somewhere else?
