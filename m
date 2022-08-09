From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.unittestCheckHook: init
Date: Tue, 09 Aug 2022 17:01:07 +0000
Message-ID: <185430.rc941586634@nixpkgs.nixlore.dev>
In-Reply-To: <185430.patch.e8fbb38a5138@nixpkgs.nixlore.dev>
References: <185430@nixpkgs.nixlore.dev> <185430.patch.e8fbb38a5138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185430#discussion_r941586634
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -734,6 +734,24 @@ work in any of the formats supported by `buildPythonPackage` currently,
> [...]
> +
> +```
> +  checkInputs = [ unittestCheckHook ];
> +
> +  unittestFlags = [ "-s" "tests" "-v" ];
> +```
> +
> +translates to:

This seems a bit strange. The hook implements a phase, and that phase runs a pre and post hook. Also, in the above you pass in flags but in the bottom they're missing.
