From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] semiphemeral: init at 0.6
Date: Sun, 25 Apr 2021 21:34:43 +0000
Message-ID: <120619.rc619882037@nixpkgs.nixlore.dev>
In-Reply-To: <120619.r644183567@nixpkgs.nixlore.dev>
References: <120619@nixpkgs.nixlore.dev> <120619.r644183567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120619#discussion_r619882037
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/social/twitter/semiphemeral/default.nix b/pkgs/tools/social/twitter/semiphemeral/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "c90d73b14c826f262b1339d1f5926c5abc6431181090ea87177af821c0866fb7";
> +  };
> +
> +  pythonImportsCheck = [ "semiphemeral" ];
> +
> +  propagatedBuildInputs = [ click sqlalchemy flask tweepy colorama ];

```suggestion
  propagatedBuildInputs = with python3.pkgs; [ click sqlalchemy flask tweepy colorama ];
```
