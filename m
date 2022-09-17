From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] tandoor-recipes: init at 1.4.1
Date: Sat, 17 Sep 2022 17:49:11 +0000
Message-ID: <191532.rc973611447@nixpkgs.nixlore.dev>
In-Reply-To: <191532.patch.8c3ae3902d6c@nixpkgs.nixlore.dev>
References: <191532@nixpkgs.nixlore.dev> <191532.patch.8c3ae3902d6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191532#discussion_r973611447
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyrdfa3/default.nix b/pkgs/development/python-modules/pyrdfa3/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +      sha256 = "sha256-AOp+o5eBWYgrdb+XdOwAGEiI5AmYSqs8x9Wf1qS9/wQ=";
> +    })
> +  ];
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-FXZjqSuH3zRbb2m94jXf9feXiRYI4S/h5PqNrWhxMa4=";
> +  };

```suggestion
  src = fetchPypi {
    inherit pname version;
    sha256 = "sha256-FXZjqSuH3zRbb2m94jXf9feXiRYI4S/h5PqNrWhxMa4=";
  };

  patches = [
    # Syntax error in the setup.py file
    (fetchpatch {
      url = "https://github.com/chartbeat-labs/pyrdfa3/commit/498205ee6c9bd48f406e3460e4ebd83183fcfbad.patch";
      sha256 = "sha256-AOp+o5eBWYgrdb+XdOwAGEiI5AmYSqs8x9Wf1qS9/wQ=";
    })
  ];
```
