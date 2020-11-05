From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] WIP: Python: wrap and patch using `requiredPythonModules` instead of `propagatedBuildInputs`
Date: Thu, 05 Nov 2020 17:20:14 +0000
Message-ID: <102613.c722518630@nixpkgs.nixlore.dev>
In-Reply-To: <102613@nixpkgs.nixlore.dev>
References: <102613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102613#issuecomment-722518630
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, backporting is more difficult, and out-of-tree code will break.

> It might be nice to do have some deprecation where, "Using propagatedBuildInputs in a buildPython{Package,Application} has been deprecated, please use requirePythonModules instead".

That's unfortunately not possible, because there are still legitimate cases for using `propagatedBuildInputs`. Now, typically we try to avoid propagation, but it is a feature of `mkDerivation` which I don't think we should break.
