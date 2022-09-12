From: "gbpdt" <gbpdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.apache-airflow: bump to 2.3.4 and fix
Date: Mon, 12 Sep 2022 08:11:45 +0000
Message-ID: <188306.rc968108495@nixpkgs.nixlore.dev>
In-Reply-To: <188306.rc967531288@nixpkgs.nixlore.dev>
References: <188306@nixpkgs.nixlore.dev> <188306.rc967531288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188306#discussion_r968108495
X-GitHub-Login: gbpdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apache-airflow/update-providers.py b/pkgs/development/python-modules/apache-airflow/update-providers.py
> @@ -0,0 +1,226 @@
> [...]
> +    if req in PKG_PREFERENCES:
> +        return f"{PKG_SET}.{PKG_PREFERENCES[req]}"
> +    attr_paths = []
> +    names = [req]
> +    # E.g. python-mpd2 is actually called python3.6-mpd2
> +    # instead of python-3.6-python-mpd2 inside Nixpkgs
> +    if req.startswith("python-") or req.startswith("python_"):
> +        names.append(req[len("python-") :])

Yep, I tried to base this as much as possible on the script @mweinelt refers to (https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/home-assistant/parse-requirements.py)
