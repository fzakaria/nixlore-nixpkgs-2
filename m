From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/test-driver: fix #153766
Date: Tue, 11 Jan 2022 12:30:39 +0000
Message-ID: <153866.rc782100215@nixpkgs.nixlore.dev>
In-Reply-To: <153866.rc780668625@nixpkgs.nixlore.dev>
References: <153866@nixpkgs.nixlore.dev> <153866.rc780668625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153866#discussion_r782100215
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test_driver/machine.py b/nixos/lib/test-driver/test_driver/machine.py
> @@ -336,6 +338,10 @@ def __init__(
>          self.name = name
>          self.start_command = start_command
>  
> +        if out_dir is None:
> +            out_dir = Path(".").resolve()

agree, but I think that check should be happening in the initialization of Driver, not in parsing the arguments. I rebased and pushed a new commit to fix this, please verify
