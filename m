From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] revive: init at 1.2.1
Date: Fri, 24 Jun 2022 10:16:16 +0000
Message-ID: <176812.rc905927538@nixpkgs.nixlore.dev>
In-Reply-To: <176812.rc895690936@nixpkgs.nixlore.dev>
References: <176812@nixpkgs.nixlore.dev> <176812.rc895690936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176812#discussion_r905927538
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/revive/default.nix b/pkgs/development/tools/revive/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "mgechev";
> +    repo = "revive";
> +    rev = "v${version}";
> +    sha256 = "sha256-V0YWp4zQduW+cnuiVoEAPxDnsA4OR0TnJdoOF9TdRjw=";
> +  };
> +
> +  doCheck = false;

Yeah that's better although typically I add a comment that explains what the specific issue is rather than which tests are broken e.g:

"several tests use networking" etc

I've not ran the tests yet but looking at the code I'm a bit confused why there are issues :thinking:
