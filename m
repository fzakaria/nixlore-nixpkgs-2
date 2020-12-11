From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofimoji: unbreak
Date: Fri, 11 Dec 2020 13:52:59 +0000
Message-ID: <106636.rc540961787@nixpkgs.nixlore.dev>
In-Reply-To: <106636.patch.dbd7c0fa1186@nixpkgs.nixlore.dev>
References: <106636@nixpkgs.nixlore.dev> <106636.patch.dbd7c0fa1186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106636#discussion_r540961787
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rofimoji/default.nix b/pkgs/applications/misc/rofimoji/default.nix
> @@ -25,6 +25,8 @@ buildPythonApplication rec {
>      sha256 = "08ayndpifr04njpijc5n5ii5nvibfpab39p6ngyyj0pb43792a8j";
>    };
>  
> +  patches = [ ./fix-pyxdg-version.patch ];

```suggestion
  postPatch = "substituteInPlace setup.py --replace 'pyxdg==0.26' 'pyxdg'";
```
I'd suggest this instead of a file patch, especially for this simple of a change. File patches are mildly fragile (they depend on context), and they add another file to the already-large ``nixpkgs`` repo.

Additionally, I suggest unpinning ``pyxdg`` entirely unless there's an explicit reason not to. This will prevent issues in the future if the version changes (though ``>=  > ==``), and lets the integration tests do their job of catching build issues in the python package set.
