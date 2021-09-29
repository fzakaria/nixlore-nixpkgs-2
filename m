From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alot: 0.9.1 -> 0.10
Date: Wed, 29 Sep 2021 08:23:00 +0000
Message-ID: <139603.rc718270830@nixpkgs.nixlore.dev>
In-Reply-To: <139603.patch.dbe566a1843b@nixpkgs.nixlore.dev>
References: <139603@nixpkgs.nixlore.dev> <139603.patch.dbe566a1843b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139603#discussion_r718270830
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/alot/default.nix b/pkgs/development/python-modules/alot/default.nix
> @@ -35,11 +35,18 @@ buildPythonPackage rec {
> [...]
> +  checkInputs = [ gawk future mock gnupg procps pytestCheckHook ];
> +  #checkPhase = "pytest";
> +  # some twisted tests need the network (test_env_set... )
> +  disabledTests = [
> +    "test_env_set"
> +    "test_no_spawn_no_stdin_attached"
> +     #"tests/test_helper.py::TestCallCmdAsync::test_env_set"
> +     #"tests/commands/test_global.py::TestExternalCommand::test_no_spawn_no_stdin_attached"

```suggestion
```
