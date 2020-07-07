From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vimplugins: update.py supports GitHub Access tokens; add completion-nvim, completion-treesitter
Date: Tue, 07 Jul 2020 09:16:19 +0000
Message-ID: <91656.rc450724109@nixpkgs.nixlore.dev>
In-Reply-To: <91656.patch.a957776ee244@nixpkgs.nixlore.dev>
References: <91656@nixpkgs.nixlore.dev> <91656.patch.a957776ee244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91656#discussion_r450724109
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/update.py b/pkgs/misc/vim-plugins/update.py
> @@ -91,9 +96,8 @@ def __repr__(self) -> str:
>      @retry(urllib.error.URLError, tries=4, delay=3, backoff=2)
>      def has_submodules(self) -> bool:
>          try:
> -            urllib.request.urlopen(
> -                self.url(f"blob/{self.branch}/.gitmodules"), timeout=10
> -            ).close()
> +            req = makeRequest(self.url(f"blob/{self.branch}/.gitmodules"))

```suggestion
            req = make_request(self.url(f"blob/{self.branch}/.gitmodules"))
```
