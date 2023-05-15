From: "gbpdt" <gbpdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Move apache-airflow out of python package set
Date: Mon, 15 May 2023 13:09:54 +0000
Message-ID: <231187.c1547833478@nixpkgs.nixlore.dev>
In-Reply-To: <231187@nixpkgs.nixlore.dev>
References: <231187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231187#issuecomment-1547833478
X-GitHub-Login: gbpdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For our use-cases there is a benefit to it staying in the python package set: we have some cases where we have a large curated python env, based on python3Packages, which contains airflow.

If airflow is in nixpkgs python3Packages it's obviously less work for us, but more importantly it's tested with the rest of the package set. This means issues like the one we're currently workingon are likely to be found earlier and hopefully resolved earlier. If we add it to python3Packages ourselves in an overlay, we only find the issues when we upgrade nixpkgs and any fixes/forks are likely to remain internal rather than being available to others.
