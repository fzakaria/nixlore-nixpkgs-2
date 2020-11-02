From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Unbreak paperspace
Date: Mon, 02 Nov 2020 13:03:28 +0000
Message-ID: <102424.rc515956221@nixpkgs.nixlore.dev>
In-Reply-To: <102424.patch.a1735ae5237a@nixpkgs.nixlore.dev>
References: <102424@nixpkgs.nixlore.dev> <102424.patch.a1735ae5237a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102424#discussion_r515956221
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gradient_statsd/default.nix b/pkgs/development/python-modules/gradient_statsd/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "iWlNX43ZtvU73wz4+8DgDulQNOnssJGxTBkvAaLj530=";
> +  };
> +
> +  propagatedBuildInputs = [ requests datadog ]
> +    ++ lib.optional python.isPy2 configparser;

```suggestion
  propagatedBuildInputs = [ requests datadog ];
```
