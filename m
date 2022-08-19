From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dendrite: 0.9.3 -> 0.9.4
Date: Fri, 19 Aug 2022 22:19:50 +0000
Message-ID: <187519.rc950587733@nixpkgs.nixlore.dev>
In-Reply-To: <187519.patch.df4e0c3e64ed@nixpkgs.nixlore.dev>
References: <187519@nixpkgs.nixlore.dev> <187519.patch.df4e0c3e64ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187519#discussion_r950587733
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dendrite/default.nix b/pkgs/servers/dendrite/default.nix
> @@ -3,17 +3,20 @@
> [...]
>      rev = "v${version}";
> -    sha256 = "sha256-A/4FN0FYuhP5AO7yQq/o5ZJKEJAotfervot70Scgj6M=";
> +    sha256 = "sha256-UB51Rd0AWEfj6qTfrRSWK/dq9MdLCqYoR/Gjwf65ZQk=";
>    };
>  
>    vendorSha256 = "sha256-tgVImIfn1lPTYGXczoAxVta3L+VR0v13KowLIYQ7bwY=";
>  
> +  # some tests are racy, re-enable once upstream has fixed them

We're running into this on [Hydra](https://hydra.nixos.org/build/187746682), and this release includes [a fix for it](https://github.com/matrix-org/dendrite/pull/2654). However, after talking to upstream, there seem to be at least one test that is still racy. I considered removing just that one test, like we do already, but what if another racy test crops up, are we just going to keep playing whack-a-mole?

Open to thoughts on this, I could totally be thinking about this the wrong way.
