From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.nocturne: init at unstable-2022-10-15
Date: Sun, 08 Jan 2023 03:38:11 +0000
Message-ID: <208847.rc1064077180@nixpkgs.nixlore.dev>
In-Reply-To: <208847.patch.0fb94ef0d86e@nixpkgs.nixlore.dev>
References: <208847@nixpkgs.nixlore.dev> <208847.patch.0fb94ef0d86e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208847#discussion_r1064077180
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nocturne/dependencies.patch b/pkgs/development/python-modules/nocturne/dependencies.patch
> @@ -0,0 +1,27 @@
> [...]
> +--- a/setup.py
> ++++ b/setup.py
> +@@ -92,6 +92,8 @@ def main():
> +     # with open("./requirements.txt", "r") as f:
> +     #     requires = f.read().splitlines()
> +     setup(
> ++        # Adding `packages=` is necessary to get `python setup.py install` to work
> ++        packages=["nocturne", "cfgs"],

I didn't check locally since nixpkgs-review is broken, but does this cause a top-level importable `cfgs` package to be created?
