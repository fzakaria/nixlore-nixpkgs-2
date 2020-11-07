From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] WIP: Python: wrap and patch using `requiredPythonModules` instead of `propagatedBuildInputs`
Date: Sat, 07 Nov 2020 17:58:06 +0000
Message-ID: <102613.c723475314@nixpkgs.nixlore.dev>
In-Reply-To: <102613@nixpkgs.nixlore.dev>
References: <102613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102613#issuecomment-723475314
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

would we lose any functionality by changing:
```
propagatedBuildInputs = propagatedDerivationInputs ++ requiredPythonModules_;
```
to
```
propagatedBuildInputs = propagatedDerivationInputs;
```
seems weird to filter out the python packages, just to reintroduce them again.

EDIT:
The answer is yes, in some cases the packages wont be visible.
