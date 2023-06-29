From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab: allow usage of advanced search feature
Date: Thu, 29 Jun 2023 10:25:08 +0000
Message-ID: <220325.rc1246438163@nixpkgs.nixlore.dev>
In-Reply-To: <220325.patch.e977a4f8a0e2@nixpkgs.nixlore.dev>
References: <220325@nixpkgs.nixlore.dev> <220325.patch.e977a4f8a0e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220325#discussion_r1246438163
X-GitHub-Login: yayayayaka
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

[nix-update](https://github.com/Mic92/nix-update) already takes care of updating the vendor hash according to their [README](https://github.com/Mic92/nix-update/blob/master/README.md#features).
