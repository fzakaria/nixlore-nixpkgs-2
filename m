From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.apache-airflow: bump to 2.3.4 and fix
Date: Fri, 09 Sep 2022 23:02:09 +0000
Message-ID: <188306.rc967530868@nixpkgs.nixlore.dev>
In-Reply-To: <188306.patch.053f9a8f32ee@nixpkgs.nixlore.dev>
References: <188306@nixpkgs.nixlore.dev> <188306.patch.053f9a8f32ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188306#discussion_r967530868
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apache-airflow/update-providers.py b/pkgs/development/python-modules/apache-airflow/update-providers.py
> @@ -0,0 +1,226 @@
> [...]
> +}
> +
> +
> +def get_version():
> +    with open(os.path.dirname(sys.argv[0]) + "/default.nix") as fh:
> +        # A version consists of digits, dots, and possibly a "b" (for beta)
> +        m = re.search('version = "([\\d\\.b]+)";', fh.read())
> +        return m.group(1)

We should get the version via nix.
