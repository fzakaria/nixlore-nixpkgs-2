From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Move apache-airflow out of python package set
Date: Sun, 14 May 2023 23:07:57 +0000
Message-ID: <231187.c1547022431@nixpkgs.nixlore.dev>
In-Reply-To: <231187@nixpkgs.nixlore.dev>
References: <231187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231187#issuecomment-1547022431
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no harm to living outside of the python package set. You inherit all of its packages. Airflow specific packages would need to live in `apache-airflow.python.pkgs`, which can carry overrides that make it work.

Airflow can use `buildPythonApplication` and have `apache-airflow = toPythonLibrary apache-airflow { };` in its python package overrides.

I don't get the why it needs to live in python packages. It will break again and again with no means to fixing it.

The whole story is similar to ansible (blocking resolvelib updates) and buildbot (being consistently broken, because the upstream releases cannot keep up with our package set update cycle).

#225195 is when buildbot moved out of the package set.
