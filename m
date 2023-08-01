From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Switch to PyPA build, installer, and flit-core to build Python packages
Date: Tue, 01 Aug 2023 11:44:08 +0000
Message-ID: <245509.c1660146417@nixpkgs.nixlore.dev>
In-Reply-To: <245509@nixpkgs.nixlore.dev>
References: <245509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245509#issuecomment-1660146417
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we really need to explicitly add `wheel` everywhere? Maybe setuptools and friends should just propagate it.

setuptools (pkg_resources) does not need wheel during runtime.


> I can see this perspective – it's good enough for all or nearly all cases, less work, and less breakage. My personal preference is to follow [PEP 517](https://peps.python.org/pep-0517/) exactly or choose the option that defines the dependency explicitly for clarity. To address the extra work and breakage issue, I'm willing to spend time perusing Hydra runs and bug reports to fix everything. I welcome counterpoints to this line of thought too.

I agree we should in Nixpkgs aim to be exact with our dependencies. Given the significant change in this PR, I can imagine a second follow-up PR to do this part correctly. Instead of adding wheel as runtime dependency, can we add it as build dependency by adding it to the build hook. Or does this cause trouble with bootstrapping?

> Doesn't `build` inherently require `wheel` anyway?

Actual wheel building is up to the backend itself, so that should be a no.
