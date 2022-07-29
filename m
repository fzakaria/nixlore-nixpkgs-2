From: "gytis-ivaskevicius" <gytis-ivaskevicius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flare-floss: 1.7.0 -> 2.0.0
Date: Fri, 29 Jul 2022 12:41:29 +0000
Message-ID: <182814.rc933204753@nixpkgs.nixlore.dev>
In-Reply-To: <182814.patch.ec0058d69ead@nixpkgs.nixlore.dev>
References: <182814@nixpkgs.nixlore.dev> <182814.patch.ec0058d69ead@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182814#discussion_r933204753
X-GitHub-Login: gytis-ivaskevicius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/flare-floss/default.nix b/pkgs/tools/security/flare-floss/default.nix
> @@ -1,45 +1,110 @@
> [...]
> +    src = fetchPypi {
> +      inherit pname version;
> +      sha256 = "sha256-EJzVhcrEEpf3EQPDxCrG73N58peI61TLdRvlpmO7I1o=";
> +    };
> +
> +    propagatedBuildInputs = [ decorator_4_4_2 setuptools ];
> +    checkInputs = [ nose pytest pytestCheckHook ];
> +  };

Consider defining global derivation version alias. Tho I am not sure what the correct way of doing this
