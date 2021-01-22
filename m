From: "hartwork" <hartwork@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-big-picture: 1.0.0 -> 1.1.1
Date: Fri, 22 Jan 2021 10:37:22 +0000
Message-ID: <110201.rc562541752@nixpkgs.nixlore.dev>
In-Reply-To: <110201.rc561207739@nixpkgs.nixlore.dev>
References: <110201@nixpkgs.nixlore.dev> <110201.rc561207739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110201#discussion_r562541752
X-GitHub-Login: hartwork
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-big-picture/default.nix b/pkgs/applications/version-management/git-and-tools/git-big-picture/default.nix
> @@ -1,23 +1,19 @@
> [...]
>  
> -  # NOTE: Tests are disabled due to unpackaged test dependency "Scruf".
> -  #       When bumping to 1.1.0, please re-enable and use:
> -  #checkInputs = [ cram git pytest ];
> -  #checkPhase = "pytest test.py";
> -  doCheck = false;
> +  checkInputs = [ cram git graphviz pytest ];
> +  checkPhase = "pytest test.py && cram test.cram";

I didn't find anything about multiline strings blocks or so in there :thinking: (Also looked at https://nixos.org/manual/nixpkgs/stable/#chap-conventions now, same there.)
