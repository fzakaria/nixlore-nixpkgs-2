From: "jorsn" <jorsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openlp: init at 2.4.6
Date: Tue, 09 Feb 2021 12:46:25 +0000
Message-ID: <91291.rc572855217@nixpkgs.nixlore.dev>
In-Reply-To: <91291.rc572465601@nixpkgs.nixlore.dev>
References: <91291@nixpkgs.nixlore.dev> <91291.rc572465601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91291#discussion_r572855217
X-GitHub-Login: jorsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25791,6 +25791,14 @@ in
>  
>    octopus = callPackage ../applications/science/chemistry/octopus { };
>  
> +  openlp = libsForQt514.callPackage ../applications/misc/openlp { };
> +  openlpFull = openlp.override {
> +    pdfSupport = true;

In `openlp` as opposed to `openlpFull` they are turned off, and the difference in closure size is around 1.5 GB. Therefore it makes sense to me to have a minimal package and a full one. I ususally don't use the extra features, so for the basic use case (only music slides) the minimal package is sufficient.

I could unify the options such that they are jointly turned on and off. Would this be better for being simpler to test?
In principle they should be almost orthogonal (not interfering with each other), since they turn on probably independent runtime features by simply including the necessary dependencies in the closure. The only interference I know of is between `enableVlc` and `gstreamerSupport` in the discovery of different audio/video players, which can be selected at runtime. Of course I have no proof of non-interference of the rest.

I tested the feature sets of `openlp` and `openlpFull` but no other configurations.
