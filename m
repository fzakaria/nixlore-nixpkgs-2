From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] update-python-libraries: Add support for fetchgit, package can deny bulk updates, and more robust hash matching
Date: Fri, 24 Feb 2023 07:25:05 +0000
Message-ID: <216135.rc1116600221@nixpkgs.nixlore.dev>
In-Reply-To: <216135.patch.b5aeb75c8299@nixpkgs.nixlore.dev>
References: <216135@nixpkgs.nixlore.dev> <216135.patch.b5aeb75c8299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216135#discussion_r1116600221
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/update-python-libraries/update-python-libraries.py b/pkgs/development/interpreters/python/update-python-libraries/update-python-libraries.py
> @@ -344,12 +411,18 @@ def _update_package(path, target):
>      # sri hashes have been the default format since nix 2.4+
>      sri_hash = subprocess.check_output(["nix", "--extra-experimental-features", "nix-command", "hash", "to-sri", "--type", "sha256", new_sha256]).decode('utf-8').strip()

Further up (~282) we call the same command. Factor out?
