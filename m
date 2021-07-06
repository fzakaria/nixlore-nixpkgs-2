From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] discourse: Updates and fixes
Date: Tue, 06 Jul 2021 20:49:24 +0000
Message-ID: <129464.rc664868814@nixpkgs.nixlore.dev>
In-Reply-To: <129464.patch.a2dbc3af1d50@nixpkgs.nixlore.dev>
References: <129464@nixpkgs.nixlore.dev> <129464.patch.a2dbc3af1d50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129464#discussion_r664868814
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/discourse/update.py b/pkgs/servers/web-apps/discourse/update.py
> @@ -35,6 +38,15 @@ def tags(self) -> Iterable[str]:
>          versions.sort(key=lambda x: LooseVersion(x.replace('v', '')), reverse=True)
>          return versions
>  
> +    @property
> +    def latest_commit_sha(self) -> str:
> +        if self._latest_commit_sha is None:
> +            r = requests.get(f'https://api.github.com/repos/{self.owner}/{self.repo}/commits?per_page=1')

Does this use a token?
