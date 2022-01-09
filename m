From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setuptoolsCheckHook: deprecate
Date: Sun, 09 Jan 2022 08:36:43 +0000
Message-ID: <124002.rc780750547@nixpkgs.nixlore.dev>
In-Reply-To: <124002.patch.64e2365949fe@nixpkgs.nixlore.dev>
References: <124002@nixpkgs.nixlore.dev> <124002.patch.64e2365949fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124002#discussion_r780750547
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiohttp/default.nix b/pkgs/development/python-modules/aiohttp/default.nix
> @@ -53,7 +54,7 @@ buildPythonPackage rec {
>      gunicorn
>      pytest-mock
>      pytest-xdist
> -    pytestCheckHook
> +    (pytestCheckHook.override { enforcedPythonPackages = [ pytest_6_1 ]; })

maybe introduce a `pytestCheckHook_6_1`? We used to have that. Note it is a bit tricky as where to define it; cross should still work.
