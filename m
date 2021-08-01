From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: fix flaky test and run tests as group
Date: Sun, 01 Aug 2021 08:39:47 +0000
Message-ID: <132087.c890477438@nixpkgs.nixlore.dev>
In-Reply-To: <132087@nixpkgs.nixlore.dev>
References: <132087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132087#issuecomment-890477438
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry I haven't had the time to look into this yet, but just to provide some context/history here.

We've had attempts previously on fixing the "Kubernetes restart dance" using systemd dependencies. See for example this and related issues: https://github.com/NixOS/nixpkgs/pull/67563

What makes it difficult: There are currently cyclic dependencies of some components, as well as daemons that lack reconnect capabilities and thus only retry if actually restarted.

While I'm sure that a proper startup sequence _can_ be engineered, we just have to keep in mind the readability and maintainability of the code, as well as making sure that any solution doesn't cause more problems than it fixes.
