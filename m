From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab: allow usage of advanced search feature
Date: Thu, 29 Jun 2023 12:05:34 +0000
Message-ID: <220325.rc1246529885@nixpkgs.nixlore.dev>
In-Reply-To: <220325.rc1246438163@nixpkgs.nixlore.dev>
References: <220325@nixpkgs.nixlore.dev> <220325.rc1246438163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220325#discussion_r1246529885
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitlab/update.py b/pkgs/applications/version-management/gitlab/update.py
> @@ -201,6 +201,16 @@ def update_gitlab_workhorse():
> [...]
> +@cli.command('update-gitlab-elasticsearch-worker')
> +def update_gitlab_elasticsearch_worker():
> +    """Update gitlab-elasticsearch-worker"""
> +    data = _get_data_json()
> +    gitlab_elasticsearch_worker_version = data['passthru']['GITLAB_ELASTICSEARCH_INDEXER_VERSION']
> +    _call_nix_update('gitlab-elasticsearch-worker', gitlab_elasticsearch_worker_version)
> +
> +    subprocess.check_output(['./update-vendorHash.sh'], cwd='gitlab-elasticsearch-worker')

That is correct
