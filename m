From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] kakoune: find plugins with GitHub's search API
Date: Fri, 02 Apr 2021 11:58:48 +0000
Message-ID: <118109.rc606205186@nixpkgs.nixlore.dev>
In-Reply-To: <118109.patch.e3e77fac9586@nixpkgs.nixlore.dev>
References: <118109@nixpkgs.nixlore.dev> <118109.patch.e3e77fac9586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118109#discussion_r606205186
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/pluginupdate.py b/maintainers/scripts/pluginupdate.py
> @@ -495,6 +505,25 @@ def update() -> dict:
> [...]
> +                lambda repo: not repo["archived"]
> +                and not repo["disabled"]
> +                and not repo["fork"]
> +                and not repo["private"]
> +                and repo["full_name"] not in blocked_repos,
> +                items,
> +            )
> +            return {*map(lambda repo: repo["full_name"], live_repos)}

I think you can close the `with`-block after parsing the request/file.
This saves some indentation width:
```python
with urllib.request.urlopen(search_req, timeout=10) as req:
    items = json.loads(req.read().decode("utf-8"))["items"]
with open(editor.blocklist, "r") as f:
    blocked_repos = {line.strip("\n") for line in f.readlines()}
live_repos = filter(
    …
```
