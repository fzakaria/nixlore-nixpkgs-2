From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceres-solver: 2.0.0 split outputs, build dynamic, default with blas
Date: Fri, 24 Sep 2021 04:32:25 +0000
Message-ID: <139268.c926333991@nixpkgs.nixlore.dev>
In-Reply-To: <139268@nixpkgs.nixlore.dev>
References: <139268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139268#issuecomment-926333991
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I discussed [here](https://github.com/NixOS/nixpkgs/pull/130268#issuecomment-880731444), this package has `propagatedBuildInputs` that will result in unnecessary packages (particularly Eigen, which is a header only library) in downstream closures now that Ceres is built as a shared library. This means we almost certainly want to split outputs, but I don't know how hard this will be.
