From: "dmadisetti" <dmadisetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ratarmount: init at 0.14.0
Date: Tue, 12 Sep 2023 18:47:37 +0000
Message-ID: <253711.rc1323431631@nixpkgs.nixlore.dev>
In-Reply-To: <253711.patch.5e6a8a643be8@nixpkgs.nixlore.dev>
References: <253711@nixpkgs.nixlore.dev> <253711.patch.5e6a8a643be8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253711#discussion_r1323431631
X-GitHub-Login: dmadisetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ratarmount/default.nix b/pkgs/development/python-modules/ratarmount/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "3fea7487e2ae3acba73ec5db470c73021af55dc12a3234311de1e6036f7ea434";
> +  };
> +
> +  propagatedBuildInputs = [ ratarmountcore ];
> +

That being said, i'm not convinced the tests properly ran:

  checkPhase = ''                                                                                                                                                                                                                   
    runHook preCheck                                                                                                                                                                                                                
    python tests/tests.py                                                                                                                                                                                                           
    runHook postCheck                                                                                                                                                                                                               
  '';
