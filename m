From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R: Adding MKL support
Date: Wed, 18 Jan 2023 22:08:22 +0000
Message-ID: <210977.c1396156906@nixpkgs.nixlore.dev>
In-Reply-To: <210977@nixpkgs.nixlore.dev>
References: <210977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210977#issuecomment-1396156906
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, the issue is MKL has threading that's not compatible with GNU threads. If R is compiled with GNU threading then MKL has to be configured into a compatible mode with the above environment variable. As this is specifically GNU threads it doesn't happen when R is compiled with other compilers like clang, and it's hard to resolve it globally as there's no way to tell when GNU threads are being used. For R specifically we could try and handle MKL with gcc, but there are several options (propagate the threading config, or disable openmp). Open an issue and we can discuss this further if you feel we should do something. At least as we run tests by default and will pick up this issue.
