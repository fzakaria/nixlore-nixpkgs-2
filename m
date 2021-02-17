From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Package.mocket: 3.9.39 -> 3.9.40
Date: Wed, 17 Feb 2021 18:17:39 +0000
Message-ID: <113406.rc577837962@nixpkgs.nixlore.dev>
In-Reply-To: <113406.rc577753769@nixpkgs.nixlore.dev>
References: <113406@nixpkgs.nixlore.dev> <113406.rc577753769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113406#discussion_r577837962
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pook/default.nix b/pkgs/development/python-modules/pook/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    aiohttp
> +    furl
> +    jsonschema
> +    mock
> +    requests
> +    xmltodict

[`requirements.txt`](https://github.com/h2non/pook/blob/v1.0.1/requirements.txt) contains
```text
jsonschema>=2.5.1
xmltodict>=0.11.0
furl>=0.5.6
mock>=2.0.0 ; python_version < '3.3'
```
but there are is also the list of [supported clients](https://github.com/h2non/pook#supported-http-clients). Thus, `aiohttp`,  `urllib3` (`requests` pulls it in) and `requests` should be present.
