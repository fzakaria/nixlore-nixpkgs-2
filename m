From: "gbpdt" <gbpdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.apache-airflow: bump to 2.3.4 and fix
Date: Wed, 31 Aug 2022 14:23:02 +0000
Message-ID: <188306.c1233007310@nixpkgs.nixlore.dev>
In-Reply-To: <188306@nixpkgs.nixlore.dev>
References: <188306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188306#issuecomment-1233007310
X-GitHub-Login: gbpdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One other thing I'm looking to add to this PR: Airflow is packaged with a number of providers which have their own dependencies.  We use a few of them and simply add additional propagatedBuildInputs for their dependencies and additional `pythonImportsCheck`s.

I'm thinking a better way to manage this would be similar to Home Assistant components, so we'd have something like an `extraProviders` are, and a mapping of providers to their dependencies (which we could generate from the provider yaml files, e.g. https://github.com/apache/airflow/blob/main/airflow/providers/postgres/provider.yaml, again similar to HA).

Does this seem reasonable to people?  Perhaps a separate PR would be cleaner if we can get agreement on merging this one.
