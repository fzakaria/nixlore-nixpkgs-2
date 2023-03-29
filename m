From: "Alizter" <Alizter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.HoTT: 8.16 -> 8.17
Date: Wed, 29 Mar 2023 21:01:14 +0000
Message-ID: <223765.rc1152480923@nixpkgs.nixlore.dev>
In-Reply-To: <223765.rc1152469495@nixpkgs.nixlore.dev>
References: <223765@nixpkgs.nixlore.dev> <223765.rc1152469495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223765#discussion_r1152480923
X-GitHub-Login: Alizter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/HoTT/default.nix b/pkgs/development/coq-modules/HoTT/default.nix
> @@ -1,25 +1,48 @@
> [...]
> -    { case = range "8.14" "8.16"; out = coq.coq-version; }
> -  ] null;
> +  defaultVersion = with lib.versions;
> +    lib.switch coq.coq-version [{
> +      case = range "8.14" "8.17";
> +      out = coq.coq-version;
> +    }]
> +      null;

This is what nixpkgs-fmt gives. I can change it back, but it is easier to use a formatter typically.
