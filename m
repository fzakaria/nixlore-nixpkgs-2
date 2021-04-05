From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Run time closure of duplicity includes mesa drivers
Date: Mon, 05 Apr 2021 16:59:29 +0000
Message-ID: <118410.c813504328@nixpkgs.nixlore.dev>
In-Reply-To: <118410@nixpkgs.nixlore.dev>
References: <118410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118410#issuecomment-813504328
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can this be closed?

I've fixed the closure size in #118459 and the mesa issue in #118479.  But I'd still like some comments on propagatedBuildInputs.
 - Is cairo's use of them excessive?
 - Is there a way to prevent propagation?
 - Splitting into multiple outputs helps a bit here, because the `propagated-build-inputs` file is only put in the dev output.  Does this mean that every package which transitively depends on a propagatedBuildInput should have a dev output?
