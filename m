From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Unbreak paperspace
Date: Mon, 02 Nov 2020 09:14:24 +0000
Message-ID: <102424.rc515831206@nixpkgs.nixlore.dev>
In-Reply-To: <102424.patch.0887f880969c@nixpkgs.nixlore.dev>
References: <102424@nixpkgs.nixlore.dev> <102424.patch.0887f880969c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102424#discussion_r515831206
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hyperopt/default.nix b/pkgs/development/python-modules/hyperopt/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "34xIpivBYUvcN/XMVwBkqTpLgaFlWWIduazuP2U2tlg=";
> +  };
> +
> +  propagatedBuildInputs = [ future cloudpickle numpy networkx six tqdm scipy pymongo ];
> +
> +  doCheck = false;

Why are the tests disabled? We should probably replace it with importCheck.
