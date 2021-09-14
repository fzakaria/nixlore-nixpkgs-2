From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] OpenStack: init several clients
Date: Tue, 14 Sep 2021 23:37:50 +0000
Message-ID: <137838.rc708732261@nixpkgs.nixlore.dev>
In-Reply-To: <137838.patch.c3c981d590f2@nixpkgs.nixlore.dev>
References: <137838@nixpkgs.nixlore.dev> <137838.patch.c3c981d590f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137838#discussion_r708732261
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-heatclient/default.nix b/pkgs/development/python-modules/python-heatclient/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  checkInputs = [
> +    stestr
> +    testscenarios
> +    requests-mock
> +  ];
> +
> +  checkPhase = ''
> +    stestr run -e <(echo "heatclient.tests.unit.test_common_http.HttpClientTest.test_get_system_ca_file")

Please put the disabled test in its own line like I did to make diffs nicer in the future.
