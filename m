From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] arrayfire: 3.7.3 -> 3.9.0
Date: Thu, 24 Aug 2023 16:52:42 +0000
Message-ID: <250753.rc1304617284@nixpkgs.nixlore.dev>
In-Reply-To: <250753.patch.12eb3a5731af@nixpkgs.nixlore.dev>
References: <250753@nixpkgs.nixlore.dev> <250753.patch.12eb3a5731af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250753#discussion_r1304617284
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrayfire/default.nix b/pkgs/development/libraries/arrayfire/default.nix
> @@ -1,91 +1,177 @@
> [...]
> +    sha256 = "sha256-I25ylQp6kHZx6Q7Ph5r3abWlQ6yeIHIDdS1eGCyArZ0=";
> +  };
> +  clfft = fetchFromGitHub {
> +    owner = pname;
> +    repo = "clfft";
> +    rev = "760096b37dcc4f18ccd1aac53f3501a83b83449c";
> +    sha256 = "sha256-vJo1YfC2AJIbbRj/zTfcOUmi0Oj9v64NfA9MfK8ecoY=";
> +  };

Appears to be a fork of https://search.nixos.org/packages?show=clfft, last commit about a year ago. I wonder if it's actually necessary to use the fork. I see this comment which doesn't explain much: https://github.com/arrayfire/arrayfire/blob/23ee0650e034e33a70015d98f71deb350238189d/CMakeLists.txt#L83-L84

I wonder if we could instead package their clfft as a variant of ours but with `patches = [ (fetch patch...) ... ]`

In either case, a comment explaining why this fetchFromGitHub is necessary and when can it be removed would be nice
