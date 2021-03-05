From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.signify: init at 0.3.0
Date: Fri, 05 Mar 2021 18:15:42 +0000
Message-ID: <114054.rc588548769@nixpkgs.nixlore.dev>
In-Reply-To: <114054.patch.9033b0a9316f@nixpkgs.nixlore.dev>
References: <114054@nixpkgs.nixlore.dev> <114054.patch.9033b0a9316f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114054#discussion_r588548769
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/certvalidator/default.nix b/pkgs/development/python-modules/certvalidator/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  checkInputs = [ cacert ];
> +  setuptoolsCheckPhase = ''
> +    # Tests are run with a custom executor/loader
> +    # The regex to skip specific tests relies on negative lookahead of regular expressions
> +    # We're skipping the few tests that rely on the network, fetching CRLs, OCSP or remote certificates
> +    python -c 'import dev.tests; dev.tests.run("^(?!.*test_(basic_certificate_validator_tls|fetch|revocation|build_path)).*$")'
> +  '';

```suggestion
  '';
  
  pythonImportsCheck = [ "certvalidator" ];
```
