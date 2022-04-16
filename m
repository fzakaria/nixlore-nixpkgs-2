From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tracee: init at 0.7.0
Date: Sat, 16 Apr 2022 11:37:39 +0000
Message-ID: <163477.rc851618769@nixpkgs.nixlore.dev>
In-Reply-To: <163477.rc837944360@nixpkgs.nixlore.dev>
References: <163477@nixpkgs.nixlore.dev> <163477.rc837944360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163477#discussion_r851618769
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

Ok, these are the two approaches Im happy with:

1. Keep it as is at least until libbpf hits 1.0
2. Use the nixpkgs libbpf but I'll put some checks to make sure it matches the pinned version tracee wants. If the main nixpkgs libbpf goes ahead Ill pin a separate one at the right version

My preference is for option 1 since its less overhead and a minor compromise for a higher guarantee of tracee working.

Option 2 is quite a lot of work and at that point Id probably go with an option 3 which would be - just use the tracee release bin like the first draft of this PR, where we'd go from building 90% ideal solution to a less ideal one
