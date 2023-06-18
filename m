From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] paperless-ngx: 1.14.4 -> 1.16.1, python3Packages.python-ipware: init at 0.9.0, python3Packages.tika-client: init at 0.1.0
Date: Sun, 18 Jun 2023 13:23:36 +0000
Message-ID: <232210.rc1233288616@nixpkgs.nixlore.dev>
In-Reply-To: <232210.patch.4d67d1615be6@nixpkgs.nixlore.dev>
References: <232210@nixpkgs.nixlore.dev> <232210.patch.4d67d1615be6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232210#discussion_r1233288616
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tika-client/default.nix b/pkgs/development/python-modules/tika-client/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "stumpylog";
> +    repo = "tika-client";
> +    rev = version;
> +    hash = "sha256-c/4zoXxxrKA5uIz0esdNBmX1DYOiXrkCH1ePGUpEXRY=";
> +  };
> +
> +  propagatedBuildInputs = with pythonPackages; [

No `pythonPackages` usage within `python-modules`, please. Please list all dependencies as function arguments.

```suggestion
  propagatedBuildInputs = [
```
