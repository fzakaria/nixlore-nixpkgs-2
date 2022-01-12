From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pijuice: init at 1.7
Date: Wed, 12 Jan 2022 17:50:33 +0000
Message-ID: <154773.rc783309983@nixpkgs.nixlore.dev>
In-Reply-To: <154773.patch.5d888bff2777@nixpkgs.nixlore.dev>
References: <154773@nixpkgs.nixlore.dev> <154773.patch.5d888bff2777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154773#discussion_r783309983
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pijuice/default.nix b/pkgs/development/python-modules/pijuice/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  version = "1.7";
> +  disabled = pythonOlder "3.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "PiSupply";
> +    repo = "PiJuice";
> +    # Unfortunately this project doesn't tag releases. This commit altered the
> +    # __version__ field in pijuice.py

I think this is a better writing for this particular case:

```suggestion
    # rev hash retrieved from the latest modification on file Software/Source/VERSION, as this project
    # does not use Github tags facility
```

(Yes, there is a VERSION file with the same commit hash)
