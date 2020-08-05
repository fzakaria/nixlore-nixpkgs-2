From: "oyren" <oyren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtg: init at 0.4.0 (Getting Things GNOME)
Date: Wed, 05 Aug 2020 09:23:22 +0000
Message-ID: <94686.rc465592746@nixpkgs.nixlore.dev>
In-Reply-To: <94686.rc465526733@nixpkgs.nixlore.dev>
References: <94686@nixpkgs.nixlore.dev> <94686.rc465526733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94686#discussion_r465592746
X-GitHub-Login: oyren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/gtg/default.nix b/pkgs/applications/office/gtg/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +python3Packages.buildPythonApplication rec {
> +  pname = "gtg";
> +  version = "0.4";
> +
> +  src = fetchFromGitHub {
> +      owner = "getting-things-gnome";
> +      repo = "gtg";
> +      rev = "6623731f301c1b9c7b727e009f4a6462ad381c68";

Oops, I guess I was a little late last night, would that be okay?

```nix
let
  rev = "6623731f301c1b9c7b727e009f4a6462ad381c68";
in
python3Packages.buildPythonApplication rec {
  pname = "gtg";
  version = "git-${rev}";

  src = fetchFromGitHub {
    owner = "getting-things-gnome";
    repo = "gtg";
    inherit rev;
```
