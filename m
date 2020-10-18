From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mopidy-local: init at 3.1.1
Date: Sun, 18 Oct 2020 01:07:57 +0000
Message-ID: <93400.rc507001820@nixpkgs.nixlore.dev>
In-Reply-To: <93400.patch.7565d00a7c18@nixpkgs.nixlore.dev>
References: <93400@nixpkgs.nixlore.dev> <93400.patch.7565d00a7c18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93400#discussion_r507001820
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mopidy/mopidy.nix b/pkgs/applications/audio/mopidy/mopidy.nix
> @@ -16,13 +16,25 @@ pythonPackages.buildPythonApplication rec {
> [...]
>  
> -  propagatedBuildInputs = with pythonPackages; [
> -    gst-python pygobject3 pykka tornado_4 requests setuptools
> -  ] ++ stdenv.lib.optional (!stdenv.isDarwin) dbus-python;
> +  propagatedBuildInputs = [
> +    gobject-introspection
> +  ] ++ (
> +    with pythonPackages; [

```suggestion
  ] ++ (with pythonPackages; [
```
