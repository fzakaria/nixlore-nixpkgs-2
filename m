From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] WIP: Python: wrap and patch using `requiredPythonModules` instead of `propagatedBuildInputs`
Date: Tue, 10 Nov 2020 18:17:51 +0000
Message-ID: <102613.c724878433@nixpkgs.nixlore.dev>
In-Reply-To: <102613@nixpkgs.nixlore.dev>
References: <102613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102613#issuecomment-724878433
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In buildPython* the requiredPythonModules get added to buildInputs just for convenience, otherwise you would have to list them twice

Why would one need to list them twice? Python runtime deps are not required during build time and therefore should not be put in any buildInputs I'd argue. I think it would be best if python runtime deps would not have any effect on a package's build at all. This would remove the necessity to rebuild packages if their runtime deps change, which is a big deal for usability in my opinion.

The other way round, python build time deps should only end up in buildInputs and not be kept as a runtime dep.

If a python dep is needed as a build time AND runtime dep, then of course you would need to add them twice. But I guess this case is quite rare.
