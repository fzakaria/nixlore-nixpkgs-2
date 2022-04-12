From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python.withPackages`: check lambda list consists only of derivations and error otherwise
Date: Tue, 12 Apr 2022 18:14:28 +0000
Message-ID: <91916.c1097039950@nixpkgs.nixlore.dev>
In-Reply-To: <91916@nixpkgs.nixlore.dev>
References: <91916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91916#issuecomment-1097039950
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another user experienced this https://www.reddit.com/r/NixOS/comments/u1ev95/python_shell_with_nix_flake_dependency/. I would even suggest throwing an error when anything not satisfying `hasPythonModule` is in the list.

We are already checking for that so there should not be any performance impact. The concern would be that this could be considered a BC break but I would expect the error to be quite rare in practice, since people would likely notice a missing dependency.
