From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arxiv-latex-cleaner: init at v1.0.1
Date: Tue, 10 Oct 2023 04:07:29 +0000
Message-ID: <260105.rc1351366829@nixpkgs.nixlore.dev>
In-Reply-To: <260105.r1666050164@nixpkgs.nixlore.dev>
References: <260105@nixpkgs.nixlore.dev> <260105.r1666050164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260105#discussion_r1351366829
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/arxiv-latex-cleaner/default.nix b/pkgs/tools/misc/arxiv-latex-cleaner/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +, fetchFromGitHub
> +}:
> +python3Packages.buildPythonApplication rec {
> +  pname = "google-research";
> +  version = "1.0.1";
> +
> +  src = fetchFromGitHub {
> +    owner = pname;

These shouldn't share a variable, since they're semantically different.
(https://github.com/NixOS/nixpkgs/pull/260020#discussion_r1350727748)

```suggestion
    owner = "google-research";
```
