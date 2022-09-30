From: "Net-Mist" <Net-Mist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mkdocs-jupyter: init at 0.22.0
Date: Fri, 30 Sep 2022 21:13:32 +0000
Message-ID: <193735.rc984952598@nixpkgs.nixlore.dev>
In-Reply-To: <193735.rc984836135@nixpkgs.nixlore.dev>
References: <193735@nixpkgs.nixlore.dev> <193735.rc984836135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193735#discussion_r984952598
X-GitHub-Login: Net-Mist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nbconvert/default.nix b/pkgs/development/python-modules/nbconvert/default.nix
> @@ -47,6 +59,9 @@ buildPythonPackage rec {
>      # Use mistune 2.x
>      substituteInPlace setup.py \
>          --replace "mistune>=0.8.1,<2" "mistune>=2.0.3,<3"
> +
> +    substituteInPlace share/jupyter/nbconvert/templates/lab/base.html.j2 \
> +        --replace "{{ output.data['image/svg+xml'] | clean_html }}" "{{ output.data['image/svg+xml'].encode(\"utf-8\") | clean_html }}"

yes, I added a comment
