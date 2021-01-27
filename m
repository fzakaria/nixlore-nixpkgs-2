From: "jskrzypek" <jskrzypek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.apache-airflow: 1.10.5 -> 1.10.14
Date: Wed, 27 Jan 2021 01:55:18 +0000
Message-ID: <106696.rc564969132@nixpkgs.nixlore.dev>
In-Reply-To: <106696.patch.b63c13e73126@nixpkgs.nixlore.dev>
References: <106696@nixpkgs.nixlore.dev> <106696.patch.b63c13e73126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106696#discussion_r564969132
X-GitHub-Login: jskrzypek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apache-airflow/default.nix b/pkgs/development/python-modules/apache-airflow/default.nix
> @@ -102,94 +101,136 @@ buildPythonPackage rec {
> [...]
> +  pytestFlagsArray = [
> +    # Subset of tests
> +    "tests/core/"
> +    "--durations=20"  # print duration of slowest 20 tests
> +  ];
> +  disabledTests = [
> +    # Broken with KeyError: visibility_timeout in "section_dict"
> +    "test_broker_transport_options"

I had problems with a few more tests on nixos that look like they come from nixos:
```suggestion
  disabledTests = [
    # unable to actually find /bin/echo on nixos
    "test_deprecated_options_cmd"
    # has trouble finding the tempfile created on nixos
    "test_get_section_should_respect_cmd_env_variable"
    # unable to actually find /bin/bash on nixos
    "test_bash_operator_kill"
  
    # Broken with KeyError: visibility_timeout in "section_dict"
    "test_broker_transport_options"
```
