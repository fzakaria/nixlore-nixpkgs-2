From: "kip93" <kip93@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dronecan: init at 1.0.25
Date: Thu, 17 Aug 2023 08:49:13 +0000
Message-ID: <249525.rc1296887365@nixpkgs.nixlore.dev>
In-Reply-To: <249525.rc1296029592@nixpkgs.nixlore.dev>
References: <249525@nixpkgs.nixlore.dev> <249525.rc1296029592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249525#discussion_r1296887365
X-GitHub-Login: kip93
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dronecan/default.nix b/pkgs/development/python-modules/dronecan/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  version = "1.0.25";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0WKmVZwE6OgBckWWvPcn5BYqXMEt6Mr1P68UMHfRp4I=";
> +  };
> +
> +  doCheck = false;

This was due to a very weird error that I was getting on tests, and since it has been manually tested to work for our use case for a while now I did not see the harm in disabling the tests, tho I should have noted that somewhere.

But I was able to fix the tests now, not sure if it is the ideal fix since I'm overriding the default checkPhase, but the tests run successfully now.
