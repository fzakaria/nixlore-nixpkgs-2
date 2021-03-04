From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] borgmatic: init at 1.5.12
Date: Thu, 04 Mar 2021 03:02:33 +0000
Message-ID: <113620.rc587021092@nixpkgs.nixlore.dev>
In-Reply-To: <113620.patch.c026da405631@nixpkgs.nixlore.dev>
References: <113620@nixpkgs.nixlore.dev> <113620.patch.c026da405631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113620#discussion_r587021092
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/borgmatic/default.nix b/pkgs/tools/backup/borgmatic/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  # - test_borgmatic_version_matches_news_version
> +  # The file NEWS not available on the pypi source, and this test is useless
> +  # - test_collect_configuration_run_summary_logs_outputs_merged_json_results
> +  # Upstream fixed in the next version, see
> +  # https://github.com/witten/borgmatic/commit/ea6cd53067435365a96786b006aec391714501c4
> +  checkPhase = ''
> +    pytest -k 'not test_borgmatic_version_matches_news_version and not test_collect_configuration_run_summary_logs_outputs_merged_json_results'
> +  '';

```suggestion
  ignoredTests = [
    "test_borgmatic_version_matches_news_version"
    "test_collect_configuration_run_summary_logs_outputs_merged_json_results"
  ];
```
