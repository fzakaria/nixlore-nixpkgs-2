From: "gbpdt" <gbpdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.apache-airflow: bump to 2.3.4 and fix
Date: Wed, 14 Sep 2022 12:42:40 +0000
Message-ID: <188306.c1246708726@nixpkgs.nixlore.dev>
In-Reply-To: <188306@nixpkgs.nixlore.dev>
References: <188306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188306#issuecomment-1246708726
X-GitHub-Login: gbpdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Please move this package out of python-modules and from `buildPythonPackage` to `buildPythonApplication`. This should make maintenance somewhat easier.
> 
> In our use-case we use Airflow in a large python environment as just another python package alongside many others. I understand using buildPythonApplication would make it easier to vary its dependencies and maintain it like an application, similar to something like Home Assistant, but in our use-case we'd basically just need to undo that work in our own overlays (call `toPythonModule` on it and probably fix up any version overrides to be consistent with the rest of the Nixpkgs python module set). So I'd certainly vote to leave it as-is from our perspective just to save extra work, although I understand the motivation. If everyone feels this would be better for Nixpkgs as a whole I'm happy to make the change though.

Thinking about this more, I'm not sure it makes sense to move `airflow` out of the pythonPackages tree.  While it's true that the airflow backend is essentially a python application that runs independently and could have its own distinct dependencies, I think there are a number of cases where people would reasonably want to add the `airflow` package to a regular python env.  For example:
* When testing airflow DAG definition files (which are python script), it's very common to just run them to make sure they parse and execute correctly before trying to have airflow actually run them.  The most obvious way to do this would be with a nix shell based off `python3.withPackages (ps: [ps.airflow])` or similar
* It's common to write Airflow tasks using Python using the `airflow` package directly.  These don't necessarily run in the same python environment as the backend, for example they are likely to be a separate process or within a container running on kubernetes.  Again, it's reasonable for people to want to compose a package set for running these tasks using Nix, and they'd want access to the full python3Packages package set in order to implement their tasks.
* People might create their own airflow plugins and package and test them separately, again needing to be able to compose a python environment with access to the `airflow` package and an arbitrary set of other packages.

Note: I'm not personally an airflow expert, I think the above is correct but happy for someone with more experience of it to weigh in.
