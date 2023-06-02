From: "gbpdt" <gbpdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] apache-airflow: 2.5.1 -> 2.6.0, remove from python3Packages
Date: Fri, 02 Jun 2023 13:49:34 +0000
Message-ID: <235081.c1573771470@nixpkgs.nixlore.dev>
In-Reply-To: <235081@nixpkgs.nixlore.dev>
References: <235081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235081#issuecomment-1573771470
X-GitHub-Login: gbpdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > we (PDT) do need to maintain python envs which contain airflow alongside a large subset of python3Packages
> 
> Why is `toPythonModule apache-airflow` insufficient here? What changes here prevent you from doing that going forward?

That part will definitely work. My worry is that over time the airflow derivation will accumulate more and more package overrides at that are incompatible with other packages in python3Packages, and so we'll hit loads of issues we'll have to fix independently, whereas if it was maintained in python3Packages other package maintainers would notice these problems upstream and hopefully fix them, or at least raise them. Let me know if that makes sense.
