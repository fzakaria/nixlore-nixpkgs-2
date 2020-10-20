From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextinspace: init at 1.0.2
Date: Tue, 20 Oct 2020 14:00:20 +0000
Message-ID: <101102.rc508532422@nixpkgs.nixlore.dev>
In-Reply-To: <101102.patch.78ed7bc8383a@nixpkgs.nixlore.dev>
References: <101102@nixpkgs.nixlore.dev> <101102.patch.78ed7bc8383a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101102#discussion_r508532422
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/nextinspace/default.nix b/pkgs/applications/science/misc/nextinspace/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  version = "1.0.2";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0wrvdwpxwf9aq4mq377mmdlhbgy2ngzf58frp71jdbsipkhb2kcf";
> +  };
> +
> +  pythonPath = with pythonPackages; [

```suggestion
{ lib, fetchPypi, python3Packages }:

python3Packages.buildPythonPackage rec {
  pname = "nextinspace";
  version = "1.0.2";

  src = fetchPypi {
    inherit pname version;
    sha256 = "0wrvdwpxwf9aq4mq377mmdlhbgy2ngzf58frp71jdbsipkhb2kcf";
  };

  pythonPath = with python3Packages; [
```

If you use python3Packages directly you can also avoid the overwrite in callPackage.
