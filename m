From: "dylanmtaylor" <dylanmtaylor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meraki-cli: init at 1.5.0
Date: Thu, 06 Apr 2023 20:30:29 +0000
Message-ID: <222266.rc1160230700@nixpkgs.nixlore.dev>
In-Reply-To: <222266.rc1160150578@nixpkgs.nixlore.dev>
References: <222266@nixpkgs.nixlore.dev> <222266.rc1160150578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222266#discussion_r1160230700
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/meraki-cli/default.nix b/pkgs/tools/admin/meraki-cli/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +}:
> +
> +buildPythonApplication rec {
> +  pname = "meraki-cli";
> +  version = "1.5.0";
> +  format = "setuptools";
> +
> +  src = fetchFromGitHub { # We could use fetchFromPypi but it is missing files needed for tests to pass.

I can completely understand that. Using checksums was already going to be a nightmare for maintenance. Are you okay with the change going in as is? I think I incorporated all of your feedback.
