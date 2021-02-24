From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Feature/add ring doorbell
Date: Wed, 24 Feb 2021 00:12:19 +0000
Message-ID: <114181.rc581489441@nixpkgs.nixlore.dev>
In-Reply-To: <114181@nixpkgs.nixlore.dev>
References: <114181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114181#discussion_r581489441
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ring_doorbell/default.nix b/pkgs/development/python-modules/ring_doorbell/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    sha256 = "0q35sji2f4lphlr0hdpzazfbi6rrnyadh1k5q9abicr759r3gmgv";
> +  };
> +
> +  propagatedBuildInputs = [
> +    pytz
> +    requests
> +    requests_oauthlib
> +  ];

According to `install_requires` is [`oauthlib`](https://github.com/tchellomello/python-ring-doorbell/blob/master/setup.py#L28) a requirement. `oauthlib` should be mentioned even if `requests_oauthlib` is pulling it in. This avoids issues if `requests_oauthlib` drops `oauthlib`.
