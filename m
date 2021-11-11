From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nim: normalise version format
Date: Thu, 11 Nov 2021 17:43:48 +0000
Message-ID: <145519.c966495862@nixpkgs.nixlore.dev>
In-Reply-To: <145519@nixpkgs.nixlore.dev>
References: <145519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145519#issuecomment-966495862
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Putting "unstable" in the version number is wrong because the bootstrap compiler is not unstable. It is the generated C sources of the compiler from some previous point in the history of the compiler, and cannot be unstable if the stable version of the compiler is derived from it. It does not need a "normalized" version because it is simply an intermediate bootstrap compiler and should not be used to build anything but the unwrapped compiler release.

**Standardizing that everying not fiting into some release version format is unstable is stupid**. Stupid because it contradicts the intentions of authors, stupid because historically plenty of software is released without a version number, and stupid because there is no correlation between having a version number and being "stable".
