From: "kristoff3r" <kristoff3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pwntools: add bash completions
Date: Thu, 06 May 2021 17:32:40 +0000
Message-ID: <121907.rc627630296@nixpkgs.nixlore.dev>
In-Reply-To: <121907.rc627610401@nixpkgs.nixlore.dev>
References: <121907@nixpkgs.nixlore.dev> <121907.rc627610401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121907#discussion_r627630296
X-GitHub-Login: kristoff3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pwntools/default.nix b/pkgs/development/python-modules/pwntools/default.nix
> @@ -58,7 +53,19 @@ buildPythonPackage rec {
> [...]
> +  doCheck = false;
> +
> +  # Upstream has set an upper bound on unicorn because of https://github.com/Gallopsled/pwntools/issues/1538,
> +  # but since that is a niche use case and it requires extra work to get unicorn 1.0.2rc3 to work we relax
> +  # the bound here. Check if this is still necessary when updating!
> +  postPatch = ''
> +    sed -i 's/unicorn>=1.0.2rc1,<1.0.2rc4/unicorn>=1.0.2rc1/' setup.py
> +  '';

I have (almost) no preferences for how stuff is ordered in a derivation, but when you asked me to move the other one I thought it was more logical to group the phases. If you tell me how you want it then I'll do that.
