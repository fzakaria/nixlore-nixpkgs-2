From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab: allow usage of advanced search feature
Date: Wed, 05 Jul 2023 09:55:25 +0000
Message-ID: <220325.rc1252859634@nixpkgs.nixlore.dev>
In-Reply-To: <220325.patch.e977a4f8a0e2@nixpkgs.nixlore.dev>
References: <220325@nixpkgs.nixlore.dev> <220325.patch.e977a4f8a0e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220325#discussion_r1252859634
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitlab/update.py b/pkgs/applications/version-management/gitlab/update.py
> @@ -297,6 +297,14 @@ def update_gitlab_container_registry(rev: str, commit: bool):
> [...]
>  
>  
> +@cli.command('update-gitlab-elasticsearch-worker')
> +def update_gitlab_elasticsearch_worker():
> +    """Update gitlab-elasticsearch-worker"""
> +    data = _get_data_json()
> +    gitlab_elasticsearch_worker_version = data['passthru']['GITLAB_ELASTICSEARCH_INDEXER_VERSION']
> +    _call_nix_update('gitlab-elasticsearch-worker', gitlab_elasticsearch_worker_version)

```suggestion
@cli.command('update-gitlab-elasticsearch-indexer')
def update_gitlab_elasticsearch_indexer():
    """Update gitlab-elasticsearch-indexer"""
    data = _get_data_json()
    gitlab_elasticsearch_indexer_version = data['passthru']['GITLAB_ELASTICSEARCH_INDEXER_VERSION']
    _call_nix_update('gitlab-elasticsearch-indexer', gitlab_elasticsearch_indexer_version)
```
