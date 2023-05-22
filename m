From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tf-summarize: init at 0.3.2
Date: Mon, 22 May 2023 19:30:12 +0000
Message-ID: <233472.rc1200954758@nixpkgs.nixlore.dev>
In-Reply-To: <233472.patch.a747424efa38@nixpkgs.nixlore.dev>
References: <233472@nixpkgs.nixlore.dev> <233472.patch.a747424efa38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233472#discussion_r1200954758
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/tf-summarize/default.nix b/pkgs/applications/networking/cluster/tf-summarize/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  vendorSha256 = "cnybdZth7qlP2BHK8uvLCoqJtggMIkvaL2+YugiUZRE=";
> +  ldFlags = [ "-s -w -X main.version=${version}" ];
> +
> +  passthru.tests.version = testers.testVersion {
> +    package = tf-summarize;
> +    command = "tf-summarize -v";
> +    version = "development";

does `tf-summarize -v` print "development" instead of its actual package version?  If so that may suggest that your ldFlags passing main.version isn't having the intended effect
