From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vimplugins: update.py supports GitHub Access tokens; add completion-nvim, completion-treesitter
Date: Tue, 07 Jul 2020 09:05:14 +0000
Message-ID: <91656.rc450717633@nixpkgs.nixlore.dev>
In-Reply-To: <91656.patch.a957776ee244@nixpkgs.nixlore.dev>
References: <91656@nixpkgs.nixlore.dev> <91656.patch.a957776ee244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91656#discussion_r450717633
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/update.py b/pkgs/misc/vim-plugins/update.py
> @@ -71,6 +70,15 @@ def f_retry(*args: Any, **kwargs: Any) -> Any:
> [...]
> +    token = os.getenv('GITHUB_API_TOKEN')
> +    if token is not None:
> +        hdr={'Authorization': f'token {token}'}
> +        r=urllib.request.Request(url, headers=hdr)
> +        return r
> +    else:
> +        r=urllib.request.Request(url)
> +        return r

```suggestion
    headers = {}
    if token is not None:
       headers["Authorization"] = f"token {token}"
    return urllib.request.Request(url, headers=headers)
```
