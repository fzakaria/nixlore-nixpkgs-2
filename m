From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Move apache-airflow out of python package set
Date: Sun, 14 May 2023 22:33:22 +0000
Message-ID: <231187.c1547015888@nixpkgs.nixlore.dev>
In-Reply-To: <231187@nixpkgs.nixlore.dev>
References: <231187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231187#issuecomment-1547015888
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem with airflow is that some users will use it as an application, and some will also use it as a package (you can write tasks and other scripts that live outside of airflow that need to import the `airflow` module to interact with the airflow service).

However, clearly it's not possible to support airflow in python3Packages right now since it doesn't support sqlalchemy 2.x. Hence, as mentioned in #214565, I'd still propose to mark it as broken in python3Packages (since hopefully soon https://github.com/apache/airflow/issues/28723 will be addressed and we'll be able to support it again), and keep a working version of the standalone application with its own overridden package set (so people who just need the application can continue using it).

I've implemented this in a draft PR (which works but will need some cleanup): #231944. Again, not ideal but I think better than removing it from the python package set.
