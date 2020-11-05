From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] WIP: Python: wrap and patch using `requiredPythonModules` instead of `propagatedBuildInputs`
Date: Thu, 05 Nov 2020 17:15:35 +0000
Message-ID: <102613.c722515797@nixpkgs.nixlore.dev>
In-Reply-To: <102613@nixpkgs.nixlore.dev>
References: <102613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102613#issuecomment-722515797
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One consequence of this is that it will make backporting certain changes more difficult for people who are not aware of these changes.

It might be nice to do have some deprecation where, "Using `propagatedBuildInputs` in a `buildPython{Package,Application}` has been deprecated, please use requirePythonModules instead". There may be some cases where someone wanted to propagate an actual build dependency and they will need to "endure" the warning for a period, but i would say in the 99% case, it's going to be just python packages.

I have some locally packaged python packages that I use for work, and it would be a terrible user experience to try and debug why my previously working python packages aren't working.
