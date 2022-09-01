From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/contributing: enforce full commit hashes on github
Date: Thu, 01 Sep 2022 16:25:20 +0000
Message-ID: <189241.rc960864932@nixpkgs.nixlore.dev>
In-Reply-To: <189241.patch.be09c1638d11@nixpkgs.nixlore.dev>
References: <189241@nixpkgs.nixlore.dev> <189241.patch.be09c1638d11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189241#discussion_r960864932
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/coding-conventions.chapter.md b/doc/contributing/coding-conventions.chapter.md
> @@ -453,6 +453,8 @@ In the file `pkgs/top-level/all-packages.nix` you can find fetch helpers, these
>    }
>    ```
>  
> +When fetching from GitHub commits must always be referenced by their full commit hash. This is because GitHub shares commit hashes between all forks and returns a 404 if a short commit hash is ambigious. For some 6 character commits in nixpkgs this is already the case. It is a practical DoS attack to push great amounts of auto generated commits into forks and was already [demonstrated against GitHub Actions Beta](https://blog.teddykatz.com/2019/11/12/github-actions-dos.html).

```suggestion
When fetching from GitHub, commits must always be referenced by their full commit hash.
This is because GitHub shares commit hashes between all forks and returns [404 Not Found][http-404] if a short commit hash is ambiguous.
For some 6-character commit hashes in `nixpkgs` this is already the case.

It is a practical vector for a denial-of-service attack by pushing large amounts of auto generated commits into forks, and was already [demonstrated against GitHub Actions Beta][github-actions-dos].

[http-404]: https://www.rfc-editor.org/rfc/rfc7231#section-6.5.4
[github-actions-dos]: https://blog.teddykatz.com/2019/11/12/github-actions-dos.html
```
