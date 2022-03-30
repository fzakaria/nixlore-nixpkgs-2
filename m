From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tracee: init at 0.7.0
Date: Wed, 30 Mar 2022 06:20:19 +0000
Message-ID: <163477.rc838157125@nixpkgs.nixlore.dev>
In-Reply-To: <163477.rc837944360@nixpkgs.nixlore.dev>
References: <163477@nixpkgs.nixlore.dev> <163477.rc837944360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163477#discussion_r838157125
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/tracee/default.nix b/pkgs/tools/security/tracee/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +  version = "0.7.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "aquasecurity";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-Y++FWxADnj1W5S3VrAlJAnotFYb6biCPJ6dpQ0Nin8o=";
> +    fetchSubmodules = true;

I think I got it to work but I was thinking it might be best if the libbpf version was updated in tandem with tracee.

I guess we could use our libbpf until it breaks.
I might write a nixos test to make sure it stays working.
A normal test probably wont play ball since itll need sudo and can probably trace outside the sandbox
