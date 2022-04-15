From: "rafaeldtinoco" <rafaeldtinoco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tracee: init at 0.7.0
Date: Fri, 15 Apr 2022 19:19:26 +0000
Message-ID: <163477.rc851445893@nixpkgs.nixlore.dev>
In-Reply-To: <163477.rc837944360@nixpkgs.nixlore.dev>
References: <163477@nixpkgs.nixlore.dev> <163477.rc837944360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163477#discussion_r851445893
X-GitHub-Login: rafaeldtinoco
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

Please don't use your own libbpf. We test features per libbpf release (and per libbpfgo release). It is better if you use our builtin version just like we do in our packaging or else we wouldn't be able to support bugs coming from your packaging, for example.
