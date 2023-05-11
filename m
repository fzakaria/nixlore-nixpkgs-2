From: "tomaskala" <tomaskala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-secretsmanager-caching: init at 1.1.1.5
Date: Thu, 11 May 2023 15:31:56 +0000
Message-ID: <231068.c1544207272@nixpkgs.nixlore.dev>
In-Reply-To: <231068@nixpkgs.nixlore.dev>
References: <231068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231068#issuecomment-1544207272
X-GitHub-Login: tomaskala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you for the fast fix :) Have you checked it builds properly? I get following error with nixpkgs-review:
> 
> ```
> ERROR: Could not find a version that satisfies the requirement setuptools-scm (from versions: none)
> ERROR: No matching distribution found for setuptools-scm
> ```

Whoops! Sorry about that, I was only building with `nix-build` and forgot I had `sandbox = false` in my Nix config. I was missing `setuptools-scm` in `nativeBuildInputs` and also had to remove `pytest-runner` from `setup.py`.
