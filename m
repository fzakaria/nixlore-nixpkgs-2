From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bcachefs: 2023-06-28 -> 2023-09-22
Date: Tue, 03 Oct 2023 18:33:34 +0000
Message-ID: <256638.rc1344552761@nixpkgs.nixlore.dev>
In-Reply-To: <256638.patch.ac41784783be@nixpkgs.nixlore.dev>
References: <256638@nixpkgs.nixlore.dev> <256638.patch.ac41784783be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256638#discussion_r1344552761
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix b/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix
> @@ -2,40 +2,47 @@
> [...]
>  , kernel
> -, commitDate ? "2023-06-28"
>  # bcachefs-tools stores the expected-revision in:
>  #   https://evilpiepirate.org/git/bcachefs-tools.git/tree/.bcachefs_revision
>  # but this does not means that it'll be the latest-compatible revision
> -, currentCommit ? "84f132d5696138bb038d2dc8f1162d2fab5ac832"
> -, diffHash ? "sha256-RaBWBU7rXjJFb1euFAFBHWCBQAG7npaCodjp/vMYpyw="
> +, version ? lib.importJSON ./bcachefs.json

Given we might soon get rid of this kernel, it might be not worth it to have complex update logic here. Some hashes here might be enough.
