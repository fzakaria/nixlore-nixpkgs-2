From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] devito: init at unstable-2022-04-22
Date: Mon, 25 Apr 2022 16:11:00 +0000
Message-ID: <165484.rc857800200@nixpkgs.nixlore.dev>
In-Reply-To: <165484.rc857631574@nixpkgs.nixlore.dev>
References: <165484@nixpkgs.nixlore.dev> <165484.rc857631574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165484#discussion_r857800200
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/devito/update.py b/pkgs/development/python-modules/devito/update.py
> @@ -0,0 +1,85 @@
> [...]
> +    derivation[lineDer] = f"""    --replace "{requirements[lineReq]}" "" \ \n;"""
> +
> +    key = "pytest-cov"
> +    lineReq = findLine(key,requirements)[0]
> +    lineDer = findLine(key,derivation)[0]
> +    derivation[lineDer] = f"""    --replace "{requirements[lineReq]}" "" \ \n;"""
> +
> +    return derivation

@SuperSandro2000 I discussed this with some colleagues, and I find that the sed approach would be too easy to break, while my update script, although I admit is a bit overengineered, it is far more robust than a sed.
