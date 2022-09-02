From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/contributing: enforce full commit hashes on github
Date: Fri, 02 Sep 2022 10:29:19 +0000
Message-ID: <189241.rc961534735@nixpkgs.nixlore.dev>
In-Reply-To: <189241.rc960864932@nixpkgs.nixlore.dev>
References: <189241@nixpkgs.nixlore.dev> <189241.rc960864932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189241#discussion_r961534735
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

@SuperSandro2000 Okay, let me give more context for why I suggested it this way and not otherwise:

- reference links

  While this is neither accepted nor debated, I am trying to establish conventions for documentation, and provide rationale. See here specifically on [line wrapping and reference links](https://github.com/NixOS/nix.dev/pull/261/files#diff-eca12c0a30e25b4b46522ebf89465a03ba72a03f540796c979137931d8f92055R169-R179).

- short paragraphs

  Both based on anecdotal evidence as well as [authoritatively-sounding sources](https://www.plainlanguage.gov/guidelines/concise/write-short-paragraphs/) I insist on more white space in prose writing. Most Nix documentation is clumsily worded *and* visually dense, i.e. it's just hard to read. Naturally, most contributors *and* readers are not native English speakers - which is fine, and we have to get to better language iteratively, but it produces quite some of friction. What can do right now is slightly improve structure on every change.
  
- links to definitions

  We appear to have converged on using [culturally neutral language](https://github.com/NixOS/nix.dev/blob/master/CONTRIBUTING.md?plain=1#L17-L21), and I will probably make another update to accommodate the notion that in-group knowledge is also culture. (Here is a more [emotionally charged comment](https://github.com/NixOS/nixpkgs/pull/176557#discussion_r932742878) on the topic.) Assuming your readers know what 404 means without providing context is quite a bold move. If you don't define a technical term inline, please link to an authoritative definition.
