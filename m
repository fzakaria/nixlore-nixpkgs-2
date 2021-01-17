From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starspace: init at 8aee0a950aa607c023e5c91cff518bec335b5df5
Date: Sun, 17 Jan 2021 21:34:57 +0000
Message-ID: <109651.rc559241686@nixpkgs.nixlore.dev>
In-Reply-To: <109651.rc559215581@nixpkgs.nixlore.dev>
References: <109651@nixpkgs.nixlore.dev> <109651.rc559215581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109651#discussion_r559241686
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/machine-learning/starspace/default.nix b/pkgs/applications/science/machine-learning/starspace/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "facebookresearch";
> +    repo = "starspace";
> +    inherit rev;
> +    sha256 = "0sc7a37z1skb9377a1qs8ggwrkz0nmpybx7sms38xj05b702kbvj";
> +  };
> +
> +  nativeBuildInputs = [ boost165 ];

> This seems like to belong rather to buildInputs.

Applied in f8b69fa6d2fcf54548795e3e04845f304efb3a30

> Also are you use newer boost cannot be used?

[The documentation for StarSpace explicitly mentions Boost 1.63](https://github.com/facebookresearch/StarSpace#requirements), which was deleted from nixpkgs some time ago. So I used 1.65 which seems to work. 
No idea if if works with a newer version but why would we want to deviate so much from the official requirements?
