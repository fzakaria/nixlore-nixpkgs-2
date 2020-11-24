From: "cyplo" <cyplo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmark-gfm: init at 0.29.0.gfm.0
Date: Tue, 24 Nov 2020 21:01:32 +0000
Message-ID: <103809.rc529875065@nixpkgs.nixlore.dev>
In-Reply-To: <103809.rc528704183@nixpkgs.nixlore.dev>
References: <103809@nixpkgs.nixlore.dev> <103809.rc528704183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103809#discussion_r529875065
X-GitHub-Login: cyplo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cmark-gfm/default.nix b/pkgs/development/libraries/cmark-gfm/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    owner = "github";
> +    repo = "cmark-gfm";
> +    rev = version;
> +    sha256 = "0wfr3xwl4wria8vld71flv6vpsdj9aj81yqvj0azidyb8p229a1l";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +  doCheck = false;

heya, see PR description - I had troubles running tests as they load the library dynamically, not sure how to patch them so they would find and could load the library when compiled. As I tested the resulting library and binary manually I was thinking we could have the tests disabled for now as this is a new package and then I could revisit adding tests in another PR
