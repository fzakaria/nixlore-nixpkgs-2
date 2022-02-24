From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.nano: replace with script using GNU expect
Date: Thu, 24 Feb 2022 22:28:26 +0000
Message-ID: <161707.rc814321484@nixpkgs.nixlore.dev>
In-Reply-To: <161707.patch.7ef8df876791@nixpkgs.nixlore.dev>
References: <161707@nixpkgs.nixlore.dev> <161707.patch.7ef8df876791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161707#discussion_r814321484
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/nano/test-with-expect.nix b/pkgs/applications/editors/nano/test-with-expect.nix
> @@ -0,0 +1,35 @@
> [...]
> +  send "\r"
> +  sleep 1
> +  exit
> +''; in
> +runCommand "nano-test-expect"
> +{
> +  nativeBuildInputs = [ nano expect ];
> +  passthru = { inherit expect-script; };

Is this passthru needed?
