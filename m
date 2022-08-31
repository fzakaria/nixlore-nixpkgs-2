From: "gbpdt" <gbpdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.apache-airflow: bump to 2.3.4 and fix
Date: Wed, 31 Aug 2022 14:14:15 +0000
Message-ID: <188306.c1232996431@nixpkgs.nixlore.dev>
In-Reply-To: <188306@nixpkgs.nixlore.dev>
References: <188306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188306#issuecomment-1232996431
X-GitHub-Login: gbpdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please move this package out of python-modules and from `buildPythonPackage` to `buildPythonApplication`. This should make maintenance somewhat easier.

In our use-case we use Airflow in a large python environment as just another python package alongside many others.  I understand using buildPythonApplication would make it easier to vary its dependencies and maintain it like an application, similar to something like Home Assistant, but in our use-case we'd basically just need to undo that work in our own overlays (call `toPythonModule` on it and probably fix up any version overrides to be consistent with the rest of the Nixpkgs python module set).  So I'd certainly vote to leave it as-is from our perspective just to save extra work, although I understand the motivation.  If everyone feels this would be better for Nixpkgs as a whole I'm happy to make the change though.
