From: "rafaeldtinoco" <rafaeldtinoco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tracee: init at 0.7.0
Date: Sat, 16 Apr 2022 11:20:43 +0000
Message-ID: <163477.rc851617370@nixpkgs.nixlore.dev>
In-Reply-To: <163477.rc837944360@nixpkgs.nixlore.dev>
References: <163477@nixpkgs.nixlore.dev> <163477.rc837944360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163477#discussion_r851617370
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

@SuperSandro2000 I know about the cons of having a static lib redistributed and that is not something I would request from any other project usually (I'm an Ubuntu core dev). Unfortunately, libbpf isn't stable until 1.0 (they try to be, but there might be breaking changes until they're fully stable) AND we have faced issues from 0.5 to 0.7, for example. So, let's say next release (0.7.1, or 0.8) of tracee still depends on libbpf0.7 + libbpfgo0.7+xxx and you may need to update libbpf to 0.8 to follow upstream, because of others tools (like bpftool), then we would start having a problem. If your users come to our github to open an issue we would request them to drop your package and use ours (instead of recommending them to use yours like we could do). At the end, it is your decision obviously, it was just a kind request. Thanks!
