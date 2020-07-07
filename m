From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vimplugins: update.py supports GitHub Access tokens; add completion-nvim, completion-treesitter
Date: Tue, 07 Jul 2020 09:16:29 +0000
Message-ID: <91656.rc450724224@nixpkgs.nixlore.dev>
In-Reply-To: <91656.patch.a957776ee244@nixpkgs.nixlore.dev>
References: <91656@nixpkgs.nixlore.dev> <91656.patch.a957776ee244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91656#discussion_r450724224
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/update.py b/pkgs/misc/vim-plugins/update.py
> @@ -104,7 +108,8 @@ def has_submodules(self) -> bool:
>      @retry(urllib.error.URLError, tries=4, delay=3, backoff=2)
>      def latest_commit(self) -> Tuple[str, datetime]:
>          commit_url = self.url(f"commits/{self.branch}.atom")
> -        with urllib.request.urlopen(commit_url, timeout=10) as req:
> +        commit_req = makeRequest(commit_url)

```suggestion
        commit_req = make_request(commit_url)
```
