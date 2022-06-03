From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] healthchecks: init at 2.2.1
Date: Fri, 03 Jun 2022 12:04:52 +0000
Message-ID: <175919.rc888881050@nixpkgs.nixlore.dev>
In-Reply-To: <175919.rc888842630@nixpkgs.nixlore.dev>
References: <175919@nixpkgs.nixlore.dev> <175919.rc888842630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175919#discussion_r888881050
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cron-descriptor/default.nix b/pkgs/development/python-modules/cron-descriptor/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    rev = version;
> +    sha256 = "sha256-Gf7n8OiFuaN+8MqsXSg9RBPh2gXfPgjJ4xeuinGYKMw=";
> +  };
> +
> +  checkInputs = [
> +    pep8
> +    flake8
> +    pep8-naming

It's implicitly running "python setup.py test" which runs the tests you've linked as well. If i naively remove the linting test inputs, setuptools tries to download them during build time and fails ofc. So the easy way is to just let them run. An alternative could be to try running the tests with pytest to use the existing disableTests facilities in that hook.  Do you think not running linting-tests is worth the effort?
