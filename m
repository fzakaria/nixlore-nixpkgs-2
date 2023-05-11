From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.cnvkit: Change to use pytest and build on current master
Date: Thu, 11 May 2023 01:40:13 +0000
Message-ID: <231118.rc1190553526@nixpkgs.nixlore.dev>
In-Reply-To: <231118.rc1190260620@nixpkgs.nixlore.dev>
References: <231118@nixpkgs.nixlore.dev> <231118.rc1190260620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231118#discussion_r1190553526
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pomegranate/default.nix b/pkgs/development/python-modules/pomegranate/default.nix
> @@ -5,34 +5,54 @@
> [...]
>  
> -  propagatedBuildInputs = [ numpy scipy cython networkx joblib pyyaml ];
> +  propagatedBuildInputs = [ numpy scipy torch networkx scikit-learn apricot-select ];
>  
> -  nativeCheckInputs = [ pandas nose ];  # as of 0.13.5, it depends explicitly on nose, rather than pytest.
> +  nativeCheckInputs = [ nose pytestCheckHook ];
> +
> +  # These tests seem to be broken as of 1.0.0

Upstream disables `sample` in their own workflows, the other tests should be reported upstream, imo. These are the errors I get:

Summary of errors
```sh
FAILED tests/test_bayesian_network.py::test_learn_structure_chow_liu - ValueError: setting an array element with a sequence. The requested array has an inhomogeneous shape after 1 dimensions. The detected shape...
FAILED tests/test_bayesian_network.py::test_learn_structure_exact - ValueError: setting an array element with a sequence. The requested array has an inhomogeneous shape after 1 dimensions. The detected shape...
FAILED tests/test_bayesian_network_structure_learning.py::test_categorical_chow_liu - ValueError: setting an array element with a sequence. The requested array has an inhomogeneous shape after 1 dimensions. The detected shape...
FAILED tests/test_bayesian_network_structure_learning.py::test_categorical_chow_liu_weighted - ValueError: setting an array element with a sequence. The requested array has an inhomogeneous shape after 1 dimensions. The detected shape...
FAILED tests/test_bayesian_network_structure_learning.py::test_categorical_chow_liu_large - ValueError: setting an array element with a sequence. The requested array has an inhomogeneous shape after 1 dimensions. The detected shape...
FAILED tests/test_bayesian_network_structure_learning.py::test_categorical_chow_liu_large_pseudocount - ValueError: setting an array element with a sequence. The requested array has an inhomogeneous shape after 1 dimensions. The detected shape...
FAILED tests/test_bayesian_network_structure_learning.py::test_categorical_exact - ValueError: setting an array element with a sequence. The requested array has an inhomogeneous shape after 1 dimensions. The detected shape...
FAILED tests/test_bayesian_network_structure_learning.py::test_categorical_exact_weighted - ValueError: setting an array element with a sequence. The requested array has an inhomogeneous shape after 1 dimensions. The detected shape...
FAILED tests/test_bayesian_network_structure_learning.py::test_categorical_exact_exclude_parents - ValueError: setting an array element with a sequence. The requested array has an inhomogeneous shape after 1 dimensions. The detected shape...
FAILED tests/test_bayesian_network_structure_learning.py::test_categorical_exact_large - ValueError: setting an array element with a sequence. The requested array has an inhomogeneous shape after 1 dimensions. The detected shape...
FAILED tests/test_bayesian_network_structure_learning.py::test_categorical_exact_large_pseudocount - ValueError: setting an array element with a sequence. The requested array has an inhomogeneous shape after 1 dimensions. The detected shape...
FAILED tests/test_bayesian_network_structure_learning.py::test_categorical_learn_structure_chow_liu - ValueError: setting an array element with a sequence. The requested array has an inhomogeneous shape after 1 dimensions. The detected shape...
FAILED tests/test_bayesian_network_structure_learning.py::test_categorical_learn_structure_exact - ValueError: setting an array element with a sequence. The requested array has an inhomogeneous shape after 1 dimensions. The detected shape...
```
